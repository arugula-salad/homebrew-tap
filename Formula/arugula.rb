# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.251"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.251/arugula-0.70.251-x86_64-apple-darwin.tar.gz"
      sha256 "9bdcbbcce84c5a1b93cee3624e314f390c433e100b5b4fdb584f93a8df26682b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.251/arugula-0.70.251-aarch64-apple-darwin.tar.gz"
      sha256 "06dc2bff7592ae2708bb484e6815e99b62a6496772ee16ae255dc2e399182af0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.251/arugula-0.70.251-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d0406b13ec2eeb4d8139eb87bf8cbe5f814ff1e5c53721058727ba9cc10d184"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.251/arugula-0.70.251-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4409269f64f8747a31b8bd4238cf623edd7adb563054cc12c39c593e4eb8f16d"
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
