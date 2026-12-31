# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.385"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.385/arugula-0.70.385-x86_64-apple-darwin.tar.gz"
      sha256 "106766aa9a319e6e1e2aaaba284547b9d02ad0644f5c5dc51ff79f1b3675b8e5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.385/arugula-0.70.385-aarch64-apple-darwin.tar.gz"
      sha256 "6546823c17a28a01ce3b8a5f87441f8e260ff38222e6e3351d8c0761db2c8192"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.385/arugula-0.70.385-x86_64-unknown-linux-musl.tar.gz"
      sha256 "29be6b6b348419d3574ad56909606a1050a500759384ced7c8541be5a5e209a2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.385/arugula-0.70.385-aarch64-unknown-linux-musl.tar.gz"
      sha256 "05326ad9e1d3dfb26b9469ae31f5a8cf7b0ea43e11c905b954a5e34a0b468e18"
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
