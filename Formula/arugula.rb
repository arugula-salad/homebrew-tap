# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.261"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.261/arugula-0.70.261-x86_64-apple-darwin.tar.gz"
      sha256 "b4250a725902270ceb5e7d25c32b59f2d80b7d0bbb66db91187e011cb43b7f12"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.261/arugula-0.70.261-aarch64-apple-darwin.tar.gz"
      sha256 "a10ecfffd7dc6789abfad850002d1b6fc74dbb3bfd0d61932f4ee3dee5acf2cb"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.261/arugula-0.70.261-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e3939e9c3bf908ea80484c0d9b4edebd35d97594ace716b7deb26e8e5b483c6b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.261/arugula-0.70.261-aarch64-unknown-linux-musl.tar.gz"
      sha256 "43a31381a590f91f84e1ff5b9c87bf3273a18fdc261f842864a2f24d5b529d35"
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
