# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.179"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.179/arugula-0.70.179-x86_64-apple-darwin.tar.gz"
      sha256 "1aa54c9e4d71379af2662b60880759f75c29ca20987f51cce5ccdd524042739f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.179/arugula-0.70.179-aarch64-apple-darwin.tar.gz"
      sha256 "8ac3cc431c4fadec891ad5988507a498c38763ab865f830d0fa3cb9bebdf8ed9"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.179/arugula-0.70.179-x86_64-unknown-linux-musl.tar.gz"
      sha256 "abe5ad2c840165143e731a8200cdf6c16df368ef112bcfa0fd3f2dbce7cd0c4e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.179/arugula-0.70.179-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4a10cfda270a3ddfeebcf4d379730a4e18aa78ddc1d34f8cd7a6a2d2bf99a073"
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
