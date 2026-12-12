# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.307"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.307/arugula-0.70.307-x86_64-apple-darwin.tar.gz"
      sha256 "0b90bde3a21d86feb14b531f34bfb54b9fa53f35f3210abe9cfb9602518830fd"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.307/arugula-0.70.307-aarch64-apple-darwin.tar.gz"
      sha256 "3c5e6312c5d457c8e67764d24484ed3d69b3c159135ebcef7cf22f82e4d043a5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.307/arugula-0.70.307-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8825174aa9df035fcbf7032716f62375eecb4316bb542039d8b009a9b6880a1b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.307/arugula-0.70.307-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1cb5a26138e3baad0c133e21f4f141a65e45d32d684e9d224ebf83df12bf835b"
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
