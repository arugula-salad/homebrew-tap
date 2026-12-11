# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.299"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.299/arugula-0.70.299-x86_64-apple-darwin.tar.gz"
      sha256 "8a42cbe2fb7c766916f8b88e2d7dc767be2ba48de2e57140a3b69ba391528f3e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.299/arugula-0.70.299-aarch64-apple-darwin.tar.gz"
      sha256 "5a8046c8b57c4fb545b9572fef62d8495aa72f33172f3ccbb348f98881b6b161"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.299/arugula-0.70.299-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c1dca478c69a003aad747680b6b58a57f617443e8a2681dd20577d88bf27217c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.299/arugula-0.70.299-aarch64-unknown-linux-musl.tar.gz"
      sha256 "da4de9566b224e1d8c5a682fbd6b4916b735ecc36075585bb72b91b9d2495702"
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
