# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.388"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.388/arugula-0.70.388-x86_64-apple-darwin.tar.gz"
      sha256 "284d3a1046f27e7a3790df6101b21068437563a274cf997f49da406e2504b77b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.388/arugula-0.70.388-aarch64-apple-darwin.tar.gz"
      sha256 "80f9acc0c046737f524f2cbbb5065da3928d4cd5f31a7e3e95c74ff39894951f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.388/arugula-0.70.388-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a91df19997e5e68bb42fd9249c39aba705daacd524c0f6734ee76844d5f5bb0c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.388/arugula-0.70.388-aarch64-unknown-linux-musl.tar.gz"
      sha256 "88cbc7d9b6bf118b7b540088b3b77f2fa4db66b05c2c6a5dd091b9927c67d28c"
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
