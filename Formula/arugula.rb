# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.201"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.201/arugula-0.70.201-x86_64-apple-darwin.tar.gz"
      sha256 "c6f609ac5332668ac9f7c790b8a2711246e6c1ac71f5bd36bc5b735160fad1bb"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.201/arugula-0.70.201-aarch64-apple-darwin.tar.gz"
      sha256 "5fa53f15dcaf5112b8187332743b08913e2d33a69a2a5c60b1e8518540883091"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.201/arugula-0.70.201-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8f2a18f226d0207b3bde6fc44355eeee40802bca4671d551e7c221556118e9a9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.201/arugula-0.70.201-aarch64-unknown-linux-musl.tar.gz"
      sha256 "763b6c3660becaf3920f67cd9fb2e429e16f1935c2e94908853a8f636a7ade34"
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
