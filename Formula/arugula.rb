# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.392"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.392/arugula-0.70.392-x86_64-apple-darwin.tar.gz"
      sha256 "c5b35c0a61bafcf9d80d970762de73ad5c42f8676d2b5200df0d9c7f1f9e57a4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.392/arugula-0.70.392-aarch64-apple-darwin.tar.gz"
      sha256 "c66976f27b74d201f23f70ca1034ecec5635065f2ffe62712a659e271e6d1641"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.392/arugula-0.70.392-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bc9ffe22874bba64c6e10c0128c4394317848cfd1026558569da0d1d86493e90"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.392/arugula-0.70.392-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f11f13d1089ba3930cd242e8f5f19a00fa56e6acd09519bbecc1ca31d695009e"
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
