# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.356"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.356/arugula-0.70.356-x86_64-apple-darwin.tar.gz"
      sha256 "ea8e5f5526feb5989dff8ef96a439b87bfbeb9776dc2046e077bd1967c9dc8f3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.356/arugula-0.70.356-aarch64-apple-darwin.tar.gz"
      sha256 "13fff714752a25fdbcff9ef2cd98b9848caf82edc0b5d79f417d83a02147ae6e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.356/arugula-0.70.356-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e6cf7af8999f8cb6f0ab39168932c3116ea9232774660954559bd196be018530"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.356/arugula-0.70.356-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a189abfc100bbb379a9c6226d9f2b728842aecc2dca6d939ff1b13dac1b8c45b"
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
