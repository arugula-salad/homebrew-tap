# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.344"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.344/arugula-0.70.344-x86_64-apple-darwin.tar.gz"
      sha256 "85959674be8a1d9a7e88a4dd3ca08666fa9b0d493730cc3f06e588c1d7e3a036"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.344/arugula-0.70.344-aarch64-apple-darwin.tar.gz"
      sha256 "268e41aa03836319b8a279ffc2b7716a9dee7f536f7d066d3e683d81bd7617a7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.344/arugula-0.70.344-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f13be634ca6979847ab64fcabe2d0e514d7c2833713241e87627e91f5c00ae12"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.344/arugula-0.70.344-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4f24054f5a18e7f6e080d2c772b03287b303255687bef2233ba76a2da5e3c0f1"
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
