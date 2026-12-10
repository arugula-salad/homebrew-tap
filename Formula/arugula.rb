# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.275"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.275/arugula-0.70.275-x86_64-apple-darwin.tar.gz"
      sha256 "b8057d30c57ed2495e472e3cef6945994115112b01346620068cefbd7462a5f6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.275/arugula-0.70.275-aarch64-apple-darwin.tar.gz"
      sha256 "5d1371a52695e6291394dc985cc520b0b5ad8b6ea8775c9d3e4fb6dfe0785bcf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.275/arugula-0.70.275-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e0338346fe571d3e80e6a2ba58cd96f7ef04ae326fcefbd4fec93a9af8681e24"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.275/arugula-0.70.275-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f949f3e71771d01443d3389c0749b2413d613726295dfd6d4cd36eb3044ef039"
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
