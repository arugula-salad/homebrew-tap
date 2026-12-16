# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.335"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.335/arugula-0.70.335-x86_64-apple-darwin.tar.gz"
      sha256 "54aea2c2275c9d979da4f9c9caf19a3f93afcd688dec46d3bb590f3483d3c3d0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.335/arugula-0.70.335-aarch64-apple-darwin.tar.gz"
      sha256 "ff57db0702a8fa7c98311c2d13a8f4611833bb66cf2a23bcaa89f731a154d35f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.335/arugula-0.70.335-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d45aa09d8cd8865847868f41946087b351df41e1b23243c0e5dedcb6dc1f697d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.335/arugula-0.70.335-aarch64-unknown-linux-musl.tar.gz"
      sha256 "19b099babef6bc34088aaf75b44a7c0ab0b397f03e882be663edc46857e9a76a"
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
