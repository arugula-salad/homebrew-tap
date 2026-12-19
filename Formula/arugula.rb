# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.371"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.371/arugula-0.70.371-x86_64-apple-darwin.tar.gz"
      sha256 "207915d4f09758e5da7828c212bdbf40e38922f2cfe03bf84e2c1f1c082bd07f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.371/arugula-0.70.371-aarch64-apple-darwin.tar.gz"
      sha256 "4e1df5b93f831f01aed68b8e608f48ce897dab7c37f51dbf72956e773e6eea63"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.371/arugula-0.70.371-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c21a2c1e4fb7f1ac5123e440b98deb538c31c03f758e7ea7333c7b7b8993d951"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.371/arugula-0.70.371-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72cf0b30917c5283b95debd05e4552b821edf3ffd8651e5271257ecdada1b3b7"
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
