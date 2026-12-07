# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.249"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.249/arugula-0.70.249-x86_64-apple-darwin.tar.gz"
      sha256 "a737e7911c31ba834673db637606d8fa04caad88de9f41e3bd7d0c28409729af"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.249/arugula-0.70.249-aarch64-apple-darwin.tar.gz"
      sha256 "83de9a14702c5df214c8044eca3f6f4f4da92714f4f2ab3f644020ee74cab056"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.249/arugula-0.70.249-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a78a1873eac603bdbe1e5e01f502051b40f845a252471457c13622cb6f67daf4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.249/arugula-0.70.249-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d84be750b60bcd55eeb03fa7a5ddbe271bdac2dc22a54ad19be82b244d05097c"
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
