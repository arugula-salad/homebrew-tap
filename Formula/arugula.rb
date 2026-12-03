# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.210"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.210/arugula-0.70.210-x86_64-apple-darwin.tar.gz"
      sha256 "0f42197445a611e1bac3bffbb76e50fc556060eb67341cd4e8034313cffecf19"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.210/arugula-0.70.210-aarch64-apple-darwin.tar.gz"
      sha256 "ab35cf16b3ca8ed85901348d93743e983946b71b6c42f8fd44e9da5e119862dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.210/arugula-0.70.210-x86_64-unknown-linux-musl.tar.gz"
      sha256 "475560cd8ed22064985285e8827c64e20aaafd23d9d63b8863719fd13ae6ce20"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.210/arugula-0.70.210-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d74ee3b2cec7741cba14dd55eb5ce9e6548cde6468781eec21f7fab022c6d59f"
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
