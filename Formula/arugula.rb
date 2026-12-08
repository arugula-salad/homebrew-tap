# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.264"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.264/arugula-0.70.264-x86_64-apple-darwin.tar.gz"
      sha256 "571b9e63b87f29c4fff3d4f51bfd8b174c083a5e970e6a918968b79c6dc4c956"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.264/arugula-0.70.264-aarch64-apple-darwin.tar.gz"
      sha256 "126252cab940d4183adc75e922383fa2798a9900bd4046ec3e131f19fd1f44b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.264/arugula-0.70.264-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98a84beb63f6bf64cbe780e9288f6f02231f80be0eeb9179278651782753ceba"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.264/arugula-0.70.264-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ab3185c91343439c8979f87d984b32e59af73cdcc158cf0d109f64e3cf255bc1"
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
