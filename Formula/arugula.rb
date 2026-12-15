# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.333"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.333/arugula-0.70.333-x86_64-apple-darwin.tar.gz"
      sha256 "ba3a8e092c99737b1f5bc1d3b2007d01964b69c1974b1653d8d3b78f4e86a706"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.333/arugula-0.70.333-aarch64-apple-darwin.tar.gz"
      sha256 "4c7f37bccd596780317c6c607caeeadb57234d39094ae26c035583c4b4fa61d2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.333/arugula-0.70.333-x86_64-unknown-linux-musl.tar.gz"
      sha256 "727a71aacc0e314ea82d8299edeb223a03c1be13179c85106468481b8ef2d43f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.333/arugula-0.70.333-aarch64-unknown-linux-musl.tar.gz"
      sha256 "28768670c980c95699244739fe241be8cd842325201595ff7510a773c9bf8280"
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
