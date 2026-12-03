# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.207"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.207/arugula-0.70.207-x86_64-apple-darwin.tar.gz"
      sha256 "bc5e8ce0d2289697d94f8c6b436f1cd5b291302da7fa66bddff4c078760d5829"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.207/arugula-0.70.207-aarch64-apple-darwin.tar.gz"
      sha256 "c47a9cf856aa01c58a63542edc667cdd4f7c355183323b476854a19bc5f02e56"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.207/arugula-0.70.207-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08878604e0dd523fb98b60f599c0eaed6f934c80cd4aa1769edec66c3f01485f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.207/arugula-0.70.207-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f4439b930276b16036b38987450117a818397f68c81ad819e3189b075b59bbdf"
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
