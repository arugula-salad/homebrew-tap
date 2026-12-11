# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.298"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.298/arugula-0.70.298-x86_64-apple-darwin.tar.gz"
      sha256 "f988a569ba91f821880b1d854778d748e3bbc5c3c4b760677580deb8e5529fda"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.298/arugula-0.70.298-aarch64-apple-darwin.tar.gz"
      sha256 "281856abf2face05ffc6b1a20e727c63d302baab9937bba1d750ad775e23e676"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.298/arugula-0.70.298-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d33d817d2ace2d1ed595a0e9b196395e2f3a017abf59d277c8cb32e9ee4eb429"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.298/arugula-0.70.298-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21ac73ff066dde529f62679bfdf657a84f88337679cd8b2e4c7d32ac8530ff8d"
    end
  end

  def install
    bin.install "arugulad", "arugula"
  end

  def caveats
    <<~EOS
      Start the daemon as a service (a launchd agent on macOS, a systemd
      user unit on Linux), and again after each upgrade:
        arugulad install
      It copies itself to ~/.local/bin, runs from there, and prints the
      next steps: where to open it, its logs, your phone (Tailscale) and
      Arugula control. Then, for Claude Code:
        claude mcp add arugula -- arugula mcp
      Docs: https://arugula.io/#install
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/arugulad --version")
  end
end
