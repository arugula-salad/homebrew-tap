# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.372"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.372/arugula-0.70.372-x86_64-apple-darwin.tar.gz"
      sha256 "9dfed1f6f516575f02960aca75fa6e5277e93bbd5d8af9f8a118604b4de24c04"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.372/arugula-0.70.372-aarch64-apple-darwin.tar.gz"
      sha256 "728dc63399f1434cd018f94ac18ca0874859f320156c98dd6b9a383919f7f4d3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.372/arugula-0.70.372-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fab5be7d0192f2d52bd94b882e416c3d03a582c2c09538ff43085a4433b12ba6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.372/arugula-0.70.372-aarch64-unknown-linux-musl.tar.gz"
      sha256 "82fe2e977800476a40307b6f179cb02f0e9fb587936f9dd11800b1f8ae4b596d"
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
