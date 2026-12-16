# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.339"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.339/arugula-0.70.339-x86_64-apple-darwin.tar.gz"
      sha256 "c0cd4af6f49916f4fc1c92c882d7465a34d597c947b0fd45c93e62fa289a2cf5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.339/arugula-0.70.339-aarch64-apple-darwin.tar.gz"
      sha256 "1a86ff8182841152c4b7a607ebc3dacc930dcf0fb8a6a3382c46536688cd2a2e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.339/arugula-0.70.339-x86_64-unknown-linux-musl.tar.gz"
      sha256 "03182571917f2c3fac0a152ca8eb271facb302bf0f39e4ac802cffbc9d6954a7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.339/arugula-0.70.339-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3384db79be58d5adee38a1caa99ac52e0160fe64f836d824f2cd8880648585f1"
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
