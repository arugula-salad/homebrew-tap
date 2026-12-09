# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.269"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.269/arugula-0.70.269-x86_64-apple-darwin.tar.gz"
      sha256 "e6ce29acb1a489f83a52762fa0ce039706fc421e7d76ea5cfbcb2f2bc06be3dc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.269/arugula-0.70.269-aarch64-apple-darwin.tar.gz"
      sha256 "5568cf751d4247b201687d282dc57dcd8bc94fb9f76dbd4d2342bfb02b139e75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.269/arugula-0.70.269-x86_64-unknown-linux-musl.tar.gz"
      sha256 "01333c2e3d3394bfcf963103685462234c5076a4fddb88d9adcf70bc66aa4235"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.269/arugula-0.70.269-aarch64-unknown-linux-musl.tar.gz"
      sha256 "760e319f3c1081b852d7eff10169b7f55710964155b15f182b3041481d23159b"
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
