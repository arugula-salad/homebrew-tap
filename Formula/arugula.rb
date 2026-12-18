# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.366"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.366/arugula-0.70.366-x86_64-apple-darwin.tar.gz"
      sha256 "7c0fb85c304bdc73e05b598ef886773902734a3579724a850c7b1fbbd48b97fe"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.366/arugula-0.70.366-aarch64-apple-darwin.tar.gz"
      sha256 "3e4e8177ae49730e4b4ec206302cbd34d9b8c56e4397c6e36fde455d0cb15379"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.366/arugula-0.70.366-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c6c90815ed10e1ee49897ea4caa11be86fa3b67c0111cb3d38a504b25a8ae1dd"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.366/arugula-0.70.366-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b886c5a2da9157be0c75d0ba08f11dedbe89e63f53182ff946644cfb25db269b"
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
