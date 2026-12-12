# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.304"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.304/arugula-0.70.304-x86_64-apple-darwin.tar.gz"
      sha256 "62081a4522664df5862110e34aa7943582de4d32990d45c4f770a3e18defe210"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.304/arugula-0.70.304-aarch64-apple-darwin.tar.gz"
      sha256 "b4fd9cef6043c2631da1e2333df0536bd589d349cc49d2e9d281137163259b78"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.304/arugula-0.70.304-x86_64-unknown-linux-musl.tar.gz"
      sha256 "216402d6db62ea5f91077df4f51904e3324c94d39ac457a2a049517dfbfdb7f1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.304/arugula-0.70.304-aarch64-unknown-linux-musl.tar.gz"
      sha256 "516fbd62553fb7cff44441b03126e74f6e9b4fc095fe52100dfdc46b4af52eed"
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
