# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.297"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.297/arugula-0.70.297-x86_64-apple-darwin.tar.gz"
      sha256 "b91ba9f5b90354c913e981647ae1e06ba255d63784100f4bb806ef4c4b030140"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.297/arugula-0.70.297-aarch64-apple-darwin.tar.gz"
      sha256 "89c461d130a34d62b512c9df25d78a1bf1452fa6a8e9017d7ad986a17e0286ac"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.297/arugula-0.70.297-x86_64-unknown-linux-musl.tar.gz"
      sha256 "545efc6c3ca0d950b5e7b5642367cce6ac4d92e47096e929ddac6023459c767c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.297/arugula-0.70.297-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e4c426324bb637bcca663efa1ac9d0826135774f9e25d02b2a00b07d1d100de"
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
