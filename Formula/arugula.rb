# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.363"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.363/arugula-0.70.363-x86_64-apple-darwin.tar.gz"
      sha256 "2bf9338baf37845bf21d3ebdf107dde06840e1a1a8ac1adfbce1500cd4318bfe"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.363/arugula-0.70.363-aarch64-apple-darwin.tar.gz"
      sha256 "ea8a1652eb2c0822dce33b486a2da1295a624d2b4b6d3c43eeae7072028acda0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.363/arugula-0.70.363-x86_64-unknown-linux-musl.tar.gz"
      sha256 "75c7ca1dbc0db8a33c4911fc903c69d4d2bbce1cc19c5922dc1af5c898888737"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.363/arugula-0.70.363-aarch64-unknown-linux-musl.tar.gz"
      sha256 "135e27d017ad4fd9e027e02d0526bd5590bef5ea760da31e6676c53b62156b73"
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
