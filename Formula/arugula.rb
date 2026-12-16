# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.340"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.340/arugula-0.70.340-x86_64-apple-darwin.tar.gz"
      sha256 "bc6e41ba69064c33ddd210d786c1b56d654d00e858dcd2fa411595023479664e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.340/arugula-0.70.340-aarch64-apple-darwin.tar.gz"
      sha256 "be8d495defa7c8604dd8ac541082fe954d982e1f783039dc8dbac4766c65cc69"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.340/arugula-0.70.340-x86_64-unknown-linux-musl.tar.gz"
      sha256 "10067dd7eee6ab48d8cd67a5f3e900598434555aba867069b43c8167a65baaf9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.340/arugula-0.70.340-aarch64-unknown-linux-musl.tar.gz"
      sha256 "cba07b24bdc9a87ca2d47fd877d618d453fff1ece68d9b8c9e897cd88a5ed79b"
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
