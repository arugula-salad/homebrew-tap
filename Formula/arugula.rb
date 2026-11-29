# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.171"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.171/arugula-0.70.171-x86_64-apple-darwin.tar.gz"
      sha256 "4a2806d097b0bf24c4cdc0d752d7663c57ca0b159d7e22ea419efc4af74e1db6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.171/arugula-0.70.171-aarch64-apple-darwin.tar.gz"
      sha256 "e2e592fef4b3bea2144162e6feeebd5fb2d4d646c2ead11ed40a4dfba00c8e60"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.171/arugula-0.70.171-x86_64-unknown-linux-musl.tar.gz"
      sha256 "6955e20b3caef38bf6768bc17280fd665fea4f98e2e49e477c8b593d3972b488"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.171/arugula-0.70.171-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f482f6931a6db37afd9a12b55b8c5aec8ed081eeeb1ec880cfe65f5b2b401a36"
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
