# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.234"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.234/arugula-0.70.234-x86_64-apple-darwin.tar.gz"
      sha256 "93fa33f901455d3c764b0dfdaa2bdfda4f96b89fdfc3b2cf77d770a14326b02d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.234/arugula-0.70.234-aarch64-apple-darwin.tar.gz"
      sha256 "023048d0f23522174bcc23790a589d7c758b85078925aa0276182f2c19778985"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.234/arugula-0.70.234-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bcfd83d56cd4e02dbecdaa67496462b91de65fe23623b91c76e98035f4579fcb"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.234/arugula-0.70.234-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8f5d3d0d56861e02413c232a0c64be460efcfb4fa71c8942657062966ae67a31"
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
