# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.398"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.398/arugula-0.70.398-x86_64-apple-darwin.tar.gz"
      sha256 "6006a4a2d45f5e182d988bf21c883f7d7a8a7fbf2d1286bd297c97368b1b010f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.398/arugula-0.70.398-aarch64-apple-darwin.tar.gz"
      sha256 "d6b813bf316fab878b9ce615a29d826a806a5d50095825f1e00931b09138336e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.398/arugula-0.70.398-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9543a09a604455642b2b998c10c5a43074c29a085041627559171630d459bcb9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.398/arugula-0.70.398-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2cf30d09ff8211b7268915cbbb3553f0ff8bc9bacc2862fac5af1dabac5f1d12"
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
