# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.181"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.181/arugula-0.70.181-x86_64-apple-darwin.tar.gz"
      sha256 "0715888149de450c492ad655867651188ee84517fa30e429fb7c53cf1eb96795"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.181/arugula-0.70.181-aarch64-apple-darwin.tar.gz"
      sha256 "b2c38a7e1a0c67bfa89b6a028e8fa2a295b4382fd55d5e0292de64b3ebf93ae7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.181/arugula-0.70.181-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c0563c21a6bf2c4a4cdfd7bfb256f10a310acdc07e86d40a65259bd11c388e0e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.181/arugula-0.70.181-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5ea82ba0ab4664cbf1d00827c38a7523d6d0e2902c1ece2d557a52c373bcc20f"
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
