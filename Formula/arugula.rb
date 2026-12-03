# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.214"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.214/arugula-0.70.214-x86_64-apple-darwin.tar.gz"
      sha256 "eb80ead52a22cd94b858c8f1b9e83e85aa97f3dbc11f7b1774ebac4ab947dbc7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.214/arugula-0.70.214-aarch64-apple-darwin.tar.gz"
      sha256 "d6fa4a9ea6e36e1ddcdf67ef077faa97e41a26f163a78f89268a76ecd33aba7a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.214/arugula-0.70.214-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1a8309b7cb7f2cf72b616715348aeb10f447706a95ff2f4155f5045766f5ff41"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.214/arugula-0.70.214-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6027ad872a2eba36b01faa093cf622a7bdebab51275b76b0033949cff3b8a684"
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
