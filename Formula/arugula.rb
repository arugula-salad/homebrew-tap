# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.349"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.349/arugula-0.70.349-x86_64-apple-darwin.tar.gz"
      sha256 "98db665de4cf53a244eb4399bcaef70c57000237e6ee06ec831aa6895e49f999"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.349/arugula-0.70.349-aarch64-apple-darwin.tar.gz"
      sha256 "affb08c2d6b807bc0779da1bbf835c5d546b74ed43d57f22b6c782b1c6c24460"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.349/arugula-0.70.349-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bd371a332cdfbd31ce5ad9b68f063ebf0c56f7c7bb7f92843fd97a6d9992436f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.349/arugula-0.70.349-aarch64-unknown-linux-musl.tar.gz"
      sha256 "11d9b0f11fe63505bb4aafbc4c10f9fedfa53fbc60fc9f15891bf9f620c32cd3"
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
