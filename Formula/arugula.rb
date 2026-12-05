# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.239"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.239/arugula-0.70.239-x86_64-apple-darwin.tar.gz"
      sha256 "981c330ecbf5701ffdf22f25fac3f5a8a788cf07716e5578f1ae170f6f0b6776"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.239/arugula-0.70.239-aarch64-apple-darwin.tar.gz"
      sha256 "14f6be1a38ab338636ca80b76f309d85ac070c42cfe4458a3e123c684c2da811"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.239/arugula-0.70.239-x86_64-unknown-linux-musl.tar.gz"
      sha256 "eb501248df3e5ee02ba90952dbe52418e42c1dc119f8e7f88cbd7cd6b5ff4b8f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.239/arugula-0.70.239-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7db759f209166f6f5551819127a62cf8b5eeb3e084e8501d028fe1dbd71949e4"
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
