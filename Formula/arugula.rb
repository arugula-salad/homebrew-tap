# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.337"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.337/arugula-0.70.337-x86_64-apple-darwin.tar.gz"
      sha256 "6ec9bfff9d4fd4dbbd569349968b50d20c0c24ade9dc247ab7207fa318659576"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.337/arugula-0.70.337-aarch64-apple-darwin.tar.gz"
      sha256 "a8c8b9fb2c283014fa70fc019b064cca166d8fd05b676376a5b2e8595bceaf54"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.337/arugula-0.70.337-x86_64-unknown-linux-musl.tar.gz"
      sha256 "498d0828601a5d46e5691b016cdb54549ada7ac71a6d407d68f92f9f1907f0d3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.337/arugula-0.70.337-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6798e530e891e59bf17e48e5c287d1c3af78ca047006410c9f64b1e1c2e5004a"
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
