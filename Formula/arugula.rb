# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.224"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.224/arugula-0.70.224-x86_64-apple-darwin.tar.gz"
      sha256 "042521fc51594e53adfcd900931d3b10a6e9a7a6724c8b4d55eca839ea8f896f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.224/arugula-0.70.224-aarch64-apple-darwin.tar.gz"
      sha256 "9a9795d567ebdf973efa3b60f15eec5855d3f79aa7dde99b71450132d947559d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.224/arugula-0.70.224-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c5a9f9bd56f724e2aa311472bf33cd7945d223a70c0f7cd4d890b8c78fb4db0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.224/arugula-0.70.224-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f6b6c7c672f45be80b86bc06d1affe93ca8582e60354bdcae55aff0cbc41221a"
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
