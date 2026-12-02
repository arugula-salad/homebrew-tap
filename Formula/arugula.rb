# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.197"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.197/arugula-0.70.197-x86_64-apple-darwin.tar.gz"
      sha256 "3ac77a311d9ee8368619b874e140c5622c231748336c7a44cde27c59a7411c19"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.197/arugula-0.70.197-aarch64-apple-darwin.tar.gz"
      sha256 "1dbb4b989bc09d279a817d4c4cfc6289eeb53df8d0ac910381ee30c8b9391f53"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.197/arugula-0.70.197-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a55b200ee02f179808e281859d38a37ff3352dd0b22440a1622b39138e376aa7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.197/arugula-0.70.197-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e9fecfbe9b7d7ced852d835728659046d049a2e9ba5cfcfbbd679969e6bcb99b"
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
