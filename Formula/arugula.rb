# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.188"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.188/arugula-0.70.188-x86_64-apple-darwin.tar.gz"
      sha256 "4fb8c90188479cca2594221da85ac058bd126cc173f1e7e2dcf223803209f69a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.188/arugula-0.70.188-aarch64-apple-darwin.tar.gz"
      sha256 "b162f6903232d446b67564360a7cef361a43cd547a7b857c468f83e78867a620"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.188/arugula-0.70.188-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3156eae5ebfb55f31b3955be84b416fc3891f595fe0db070ee2f9036a3aec76"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.188/arugula-0.70.188-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4a74ba39028c4132b23bb7bbb95f9f9e95b58fc403db0ef2a336c0aed58c5fa"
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
