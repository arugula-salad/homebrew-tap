# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.379"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.379/arugula-0.70.379-x86_64-apple-darwin.tar.gz"
      sha256 "365b38866a1bfba9e2c0c0167140da904475c2cbee4ae8927b6125eb352eea14"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.379/arugula-0.70.379-aarch64-apple-darwin.tar.gz"
      sha256 "af3a5e21909fb6a1eb721b7687500ecb6a22155edc64a64554b295cb7c4af174"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.379/arugula-0.70.379-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ae499b9676fecafb8497520eac49e458ec1d377279c461b87d6fe4b7f1bb7a3c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.379/arugula-0.70.379-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ca46ae681f2802f89c44e2203cdff1720b271dc277650657c439e6ffaa340aa5"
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
