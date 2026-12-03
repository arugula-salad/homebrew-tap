# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.211"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.211/arugula-0.70.211-x86_64-apple-darwin.tar.gz"
      sha256 "d55ff74cb9e8230ea2ccbf3d33d0daffb9c5c5d5365e9725fc5bc96b15cadbe4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.211/arugula-0.70.211-aarch64-apple-darwin.tar.gz"
      sha256 "7e1f4ab15bcfaa5b24ae5b111151904c31489d31a17f3a731b5f70d8492873e1"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.211/arugula-0.70.211-x86_64-unknown-linux-musl.tar.gz"
      sha256 "140ffcced319dd2ed70db2f7c48d08fa4e84fc974043748f4c2d9e3d52e0048f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.211/arugula-0.70.211-aarch64-unknown-linux-musl.tar.gz"
      sha256 "198624cceec4ba8fdf800cc6dcd383acb6f331742760c175ae747c1d4c2501d7"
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
