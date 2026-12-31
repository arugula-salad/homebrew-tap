# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.381"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.381/arugula-0.70.381-x86_64-apple-darwin.tar.gz"
      sha256 "7f81713c479c57a8a5dae74fd4911b3db674f2893becaf8d382211cf1385d4e8"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.381/arugula-0.70.381-aarch64-apple-darwin.tar.gz"
      sha256 "259fdd2a4c773dc0209ceb000edabdfe9fc4b31c7d957d3cb9c367a7d1e7a649"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.381/arugula-0.70.381-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3c7cf675355e31d47bffd5fd804eeadd5fddf602048ae3761704db767c43bc58"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.381/arugula-0.70.381-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8a1e9c2c43467866d1ad82bbd80894bed2fce6879090fbb4d10c0a57a47e25e5"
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
