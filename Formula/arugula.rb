# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.286"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.286/arugula-0.70.286-x86_64-apple-darwin.tar.gz"
      sha256 "17be1fae8f87a583bf1c7465060b14a4602a7605a2109876255bfec1e1077101"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.286/arugula-0.70.286-aarch64-apple-darwin.tar.gz"
      sha256 "e2f41f238887b6c1998640f8a104b0fb7c47745c2f8cdbde965a82cf0ff6bc46"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.286/arugula-0.70.286-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1d5ad9d02fe34aa6fe2d8e2baef15d5b4f6023481200bd6d5415502ce713fdd7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.286/arugula-0.70.286-aarch64-unknown-linux-musl.tar.gz"
      sha256 "08061531d065424f348ade471d58a9fd8def63781978fafa6080a2a548635b61"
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
