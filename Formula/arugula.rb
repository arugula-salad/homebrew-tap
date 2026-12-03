# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.221"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.221/arugula-0.70.221-x86_64-apple-darwin.tar.gz"
      sha256 "0da6c2b73bd649770cad02c411723d2055110efcce258c4d4cc7e4f00ae6fa27"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.221/arugula-0.70.221-aarch64-apple-darwin.tar.gz"
      sha256 "ad419cbf8f5bb362d3b5a8549030b098274a19cfd368d562f27e4f94af361749"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.221/arugula-0.70.221-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a562c3366f1cd394e55377573a47bfb015b425a099f4d2bc0b8d473ad37b8887"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.221/arugula-0.70.221-aarch64-unknown-linux-musl.tar.gz"
      sha256 "199edc3417ab6fbb009221ad5e356b480a2cf751c6284abc68b94e9db310198f"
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
