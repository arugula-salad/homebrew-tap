# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.232"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.232/arugula-0.70.232-x86_64-apple-darwin.tar.gz"
      sha256 "cff64a84d8c91b3dbbac5ab34b83dd059bd478f20fa60ce6b09ec36bd7de8226"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.232/arugula-0.70.232-aarch64-apple-darwin.tar.gz"
      sha256 "cb92b5caaa8c1d952d1dadd6055b51278a2191cbba1aebe08410a4dd393faaa4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.232/arugula-0.70.232-x86_64-unknown-linux-musl.tar.gz"
      sha256 "35eac46aacf94399a82a4e55a2eb167d826463d53716db906544b9fae1bad54a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.232/arugula-0.70.232-aarch64-unknown-linux-musl.tar.gz"
      sha256 "6587ab263433baa9cf54a448a5237dfdc01955d3e5388161b3fbfba34fcea612"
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
