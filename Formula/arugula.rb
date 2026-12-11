# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.294"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.294/arugula-0.70.294-x86_64-apple-darwin.tar.gz"
      sha256 "ef1af7934fd3d3469c4fb4c7c5ae53043d4038343141957c1d5742db229027fe"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.294/arugula-0.70.294-aarch64-apple-darwin.tar.gz"
      sha256 "8efba0257215de0defe4bbce9f037dac18e6f7041cdcee777fbc38027c42a245"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.294/arugula-0.70.294-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ba4a97a18fd6eb40896a809932b96e951fb3a66f38d23ee274a011e8753b203c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.294/arugula-0.70.294-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a35d4baa55a1df0eeab29ffcba2202d07640907e3c08f404541cbf3a5afd61a4"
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
