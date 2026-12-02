# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.198"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.198/arugula-0.70.198-x86_64-apple-darwin.tar.gz"
      sha256 "d54814b3e307c8b353c5e09148b69c0b10e46ec700cd41fed469dc3ee38c21ff"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.198/arugula-0.70.198-aarch64-apple-darwin.tar.gz"
      sha256 "6c7310bca2c47725935aeecbb75ddf7545ce1ef93024c0176f89d1f0d201b51a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.198/arugula-0.70.198-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1423069eca9d3415fbd78f9cc1f6978b1df2e322c5c92f055798db08bd7a4b7f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.198/arugula-0.70.198-aarch64-unknown-linux-musl.tar.gz"
      sha256 "7574ed5d83c253cc6ccd714b1a826a022bb6c2cb880a14d969d87fce455124ca"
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
