# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.189"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.189/arugula-0.70.189-x86_64-apple-darwin.tar.gz"
      sha256 "27b9da2482560c7452e601cfcf7dd479517dd9157ff97b65c9bcc3734c39068f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.189/arugula-0.70.189-aarch64-apple-darwin.tar.gz"
      sha256 "750ad4c765422234264c2789aaba5d9cd5c9bcabc5669c5f517d36e8bc0552e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.189/arugula-0.70.189-x86_64-unknown-linux-musl.tar.gz"
      sha256 "712b5b91052bb6ead523c3faed6eca566287bb4b3d8e49235ba730b0a9917093"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.189/arugula-0.70.189-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f68c599800730f40e8b4f843e013dffb4add95348e1d490e597f49fd83facd14"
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
