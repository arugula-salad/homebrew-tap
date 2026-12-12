# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.312"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.312/arugula-0.70.312-x86_64-apple-darwin.tar.gz"
      sha256 "3f4fce81229f8a12589fb07e1a9890cde397721e1f8d9f696674944ac0809c51"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.312/arugula-0.70.312-aarch64-apple-darwin.tar.gz"
      sha256 "9961f5bb9c1cfdd2cecfcbf09df857ebb2c794040465930c6d659d6b5f03ee08"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.312/arugula-0.70.312-x86_64-unknown-linux-musl.tar.gz"
      sha256 "716f722c94046376b0542c36a6653cdfe969554511e6ccfff34cfdaee92051bf"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.312/arugula-0.70.312-aarch64-unknown-linux-musl.tar.gz"
      sha256 "30687cb1cf0b934c84e282d64511c74a834edaa082b93b46e595b583c56a8992"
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
