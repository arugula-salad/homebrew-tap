# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.279"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.279/arugula-0.70.279-x86_64-apple-darwin.tar.gz"
      sha256 "e2dca9d65517df4a3fefb11ed81914a9b9b4677c49a0a73b8ab60b1a9c78eb8a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.279/arugula-0.70.279-aarch64-apple-darwin.tar.gz"
      sha256 "d66deef07b4b95499b6a340525ff8a0da765daecbd393e966f758c9c88967b41"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.279/arugula-0.70.279-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2dbfca581e0938b87c9f119d0b8a7526b20ce12de35465af87d08f0a9eb6cd0c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.279/arugula-0.70.279-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a84426a9b7e864b4677618c2a62f95aa6249de0110b3d27c39b7492caf5fa4b0"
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
