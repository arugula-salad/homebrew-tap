# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.192"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.192/arugula-0.70.192-x86_64-apple-darwin.tar.gz"
      sha256 "b9d832115fae5b5067cedb4802396d36d7885535ac03e978b30886311bc237f1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.192/arugula-0.70.192-aarch64-apple-darwin.tar.gz"
      sha256 "6255d62eb667bf8c5509adbd166d131bc967f70aed59d5c4cb3d1bb13d6bbf43"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.192/arugula-0.70.192-x86_64-unknown-linux-musl.tar.gz"
      sha256 "be1775e781278d4e0a02a92bc8638926a6b7c5d218ee2db79c6cb2a0e4dd0031"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.192/arugula-0.70.192-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3f56b886011a1879fd0ba9bf4a88dad7738351c36ad971729a44d3ce3b849e90"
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
