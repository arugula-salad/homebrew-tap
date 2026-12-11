# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.293"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.293/arugula-0.70.293-x86_64-apple-darwin.tar.gz"
      sha256 "96b6ab0bfa078f25bebd88d82da67ef53d56a9d55c651bfbc4c713d9096f4af9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.293/arugula-0.70.293-aarch64-apple-darwin.tar.gz"
      sha256 "fbbf162b488ec4f036612f897d4a3f2d45a7818318ec806afa05f7d301929f50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.293/arugula-0.70.293-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ee247fb21693a58309de2edb1ddcbf5853a6b6420cd46a8a1588fe62b5307141"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.293/arugula-0.70.293-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a6ffe9531b6a97dbb9ac6ebab1111e272e96cce3663da1769369b3b64ef65131"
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
