# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.226"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.226/arugula-0.70.226-x86_64-apple-darwin.tar.gz"
      sha256 "9813c5f2b33cdac05ce14034d5f822763e367aac3606b789dadafd17785460c7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.226/arugula-0.70.226-aarch64-apple-darwin.tar.gz"
      sha256 "5c94e8ca99aecd2bc3f1fda2a714443a069145d4480f7aa23c1016cb2a136a73"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.226/arugula-0.70.226-x86_64-unknown-linux-musl.tar.gz"
      sha256 "482e0701ccd5f55b67071de084c46272db2854186a3241158e40c39b032ac16f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.226/arugula-0.70.226-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2ac2bd4300184c8beced6f123b059528aec2dfb8e849ee3a5884189067c4faa9"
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
