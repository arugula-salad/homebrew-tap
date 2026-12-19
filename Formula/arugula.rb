# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.373"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.373/arugula-0.70.373-x86_64-apple-darwin.tar.gz"
      sha256 "feb1ac43cc581a903ad37d2d72cac2d022d252c0d6040d7fb229ebe669932630"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.373/arugula-0.70.373-aarch64-apple-darwin.tar.gz"
      sha256 "52797872f900f2a085b1d4947f9d8b920a86262f3ab88b8d051968f99849ab5d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.373/arugula-0.70.373-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3feb73df32b603a8c7acf30f23af4fb8971d0ac8cf61222dc7c0e71baede7d2b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.373/arugula-0.70.373-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f0e882dc3b68465d966e6a14d50c6def56d064b2130f8b2319790313fbc8c223"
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
