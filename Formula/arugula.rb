# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.292"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.292/arugula-0.70.292-x86_64-apple-darwin.tar.gz"
      sha256 "75dd1fc5dd6344366daa338ce850e94777525ec1b32509f1cec38bb3dda1f517"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.292/arugula-0.70.292-aarch64-apple-darwin.tar.gz"
      sha256 "0aba4340ac15934b6943b3db04a184cdfca119e3df39539e0daf778814e28702"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.292/arugula-0.70.292-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f6951708e2f49501266ca7987ab5bc4374d4ab4d2a9184201e9526fcab6b3a0f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.292/arugula-0.70.292-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e4ac102707d9da9181dcd6fbb6cf36d5d5b8b0f1475e6d36aebe90e2d473184"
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
