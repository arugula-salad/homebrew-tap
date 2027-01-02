# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.394"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.394/arugula-0.70.394-x86_64-apple-darwin.tar.gz"
      sha256 "335d8b50c0a6166c7515add10e5a4ed77b85bc29e85e47fd86a18a489c274037"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.394/arugula-0.70.394-aarch64-apple-darwin.tar.gz"
      sha256 "8289878a780948385fe3721cefc19470c215c11b7a34d8243e2e70a604295f64"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.394/arugula-0.70.394-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9bc8f9e5bfd05a0c92d035ef8a66039128d40e5d6a9da0fa56e46b7f05c70301"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.394/arugula-0.70.394-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4515a42d5ae3a6c8b452246e02092f81177a23f7eb0624c32ddf014484de3e95"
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
