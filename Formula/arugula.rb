# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.376"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.376/arugula-0.70.376-x86_64-apple-darwin.tar.gz"
      sha256 "14e73adada95f03e75b3bac4a3d9c335df60f6956bb96b1b23d050ff1f0cb878"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.376/arugula-0.70.376-aarch64-apple-darwin.tar.gz"
      sha256 "81d119d77f2ea8c55566d306d95d478d64f4392308699e57566e994b55ea43be"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.376/arugula-0.70.376-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ad2241b9abda4756c787b50ba16f6f4704f422f915675af908a59b793f11736a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.376/arugula-0.70.376-aarch64-unknown-linux-musl.tar.gz"
      sha256 "35e76c55132237153e5c4ba4fafd6d15e7d6fa6ac52730b4a11897f9a88d8d8b"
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
