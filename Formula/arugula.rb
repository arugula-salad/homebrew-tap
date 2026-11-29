# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.177"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.177/arugula-0.70.177-x86_64-apple-darwin.tar.gz"
      sha256 "29939694b55f7c705427a4dd38c89ff2914d7124195f69f38ff93059ad1605a5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.177/arugula-0.70.177-aarch64-apple-darwin.tar.gz"
      sha256 "bbc7dfb9589baef797252d1c6745753551cbce49ea6dded41a27b08efeb3662e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.177/arugula-0.70.177-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4dca4d70e38da3165a12696cbb4b33237681de8f2f6a36c9b118632d30164723"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.177/arugula-0.70.177-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5269c2313994093cdf95403db63530348c82d7f3140bf22c9cc49423c7619b8f"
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
