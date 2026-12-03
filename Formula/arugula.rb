# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.216"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.216/arugula-0.70.216-x86_64-apple-darwin.tar.gz"
      sha256 "118c366f7320d85c8a4269572cb4fde18a5b7ad007dc36c79f12d7884e3cca93"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.216/arugula-0.70.216-aarch64-apple-darwin.tar.gz"
      sha256 "bb29cab7af9e89b41496b62bf49e5bbfefa0fc3a47087a76ae68158d65c21395"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.216/arugula-0.70.216-x86_64-unknown-linux-musl.tar.gz"
      sha256 "135d0d55200a76bba3f3a5cdd85be4a380598a48109bf9352315cd96d98a4bd4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.216/arugula-0.70.216-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5a4d6b4148928d23b83fa9177fd0f152b305bc52d42c3efb08e7acd7a94b11e3"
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
