# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.175"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.175/arugula-0.70.175-x86_64-apple-darwin.tar.gz"
      sha256 "c22f11f4cb9759047b5e466fd125116b019db057f2be4487dd84e832ed803e45"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.175/arugula-0.70.175-aarch64-apple-darwin.tar.gz"
      sha256 "2f13e049974db55ec4cb7b08c7c514c8c7716930f1a9b7947bbe473b4acc934a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.175/arugula-0.70.175-x86_64-unknown-linux-musl.tar.gz"
      sha256 "43b722d76984572eb280030c458bf1a421417c5ca701671be91c79a6e45a8113"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.175/arugula-0.70.175-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9c3daf6813d1c69e26e8015a57a17655fb71abcc144b71c4d11b560c8f0f4cfa"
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
