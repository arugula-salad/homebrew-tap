# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.273"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.273/arugula-0.70.273-x86_64-apple-darwin.tar.gz"
      sha256 "d08fc7b899ddb0f287558433ad0239418ca99ea2c700ed191a5026d05b639a61"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.273/arugula-0.70.273-aarch64-apple-darwin.tar.gz"
      sha256 "57ac191b8f43b73567c00edbb43ca35a8f1b21a45f8ed635cb7b59283013585e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.273/arugula-0.70.273-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4f61c72438153f8159038679588197a1b924185e30e8c936edfe65e76b9f33e0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.273/arugula-0.70.273-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e9b6d5ef9a9e55bb05d4c006823f0ca1a650d885511beb39d482824150a3763"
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
