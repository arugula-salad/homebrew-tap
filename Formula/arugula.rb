# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.280"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.280/arugula-0.70.280-x86_64-apple-darwin.tar.gz"
      sha256 "8cf62575881a4627a61af78b187f2bc5189fc85204a1e30de0ed615407d7fa3b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.280/arugula-0.70.280-aarch64-apple-darwin.tar.gz"
      sha256 "266d38fa660aa8485581933d927c1f29cfdd4bc7226e0bc1dfb98e5a4ec5c8ba"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.280/arugula-0.70.280-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9ef124ed268d20b8d4fa0a5d4f696610fef9a7822a173a6ca6e001760319f011"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.280/arugula-0.70.280-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a30eac1adec4aa03131f783a1a1893f0136d386fd7cc861217ff425d62db4e49"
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
