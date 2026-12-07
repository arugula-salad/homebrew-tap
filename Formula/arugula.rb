# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.244"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.244/arugula-0.70.244-x86_64-apple-darwin.tar.gz"
      sha256 "0f4debf659f4abe86d6c651d36c3d8a461ae1d08516ba10b44cd332f9360cc6b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.244/arugula-0.70.244-aarch64-apple-darwin.tar.gz"
      sha256 "9320b985d5f96407e69face4fbbdccd051be8f39feecb80d1bd0b970d6a5596e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.244/arugula-0.70.244-x86_64-unknown-linux-musl.tar.gz"
      sha256 "df07d5c4007e5c65ab390db6cc372967404e8ea0a994052a0b6d10f63daa767e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.244/arugula-0.70.244-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5faf6d213fd2546329be8ab889aca4a15c931f9898bb4cf18f14220ee09040a"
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
