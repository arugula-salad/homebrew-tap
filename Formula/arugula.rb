# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.313"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.313/arugula-0.70.313-x86_64-apple-darwin.tar.gz"
      sha256 "3279f21538e16fc607f7e1c71a9d294888158c951f08a1a4332e6a228d2d04c9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.313/arugula-0.70.313-aarch64-apple-darwin.tar.gz"
      sha256 "f3265fd75e39204c2a6929e6b71f270a76f2acb6454213b47c5c81bd1b9ae63b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.313/arugula-0.70.313-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e95853a818bfeef50e4b12510e89afe768f8f7f5b71535c49333cae971067e08"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.313/arugula-0.70.313-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6668106738de86ecc5c21a5bfedc0b9cfd421be7d474c2dfaccff609991d1f49"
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
