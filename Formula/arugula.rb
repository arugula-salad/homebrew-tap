# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.262"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.262/arugula-0.70.262-x86_64-apple-darwin.tar.gz"
      sha256 "7c5e8307d652e1b0ac233e22296779e598f8d43396d838197a19d79c84de1dc2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.262/arugula-0.70.262-aarch64-apple-darwin.tar.gz"
      sha256 "d0ba46464be891dbebea3850de59fc19fb6ee39c07e20b516406a8b2aacd5fcc"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.262/arugula-0.70.262-x86_64-unknown-linux-musl.tar.gz"
      sha256 "88e61ec6917e491a19172e30a92ea420410c4c932d6352a9e982f20ef4b9acef"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.262/arugula-0.70.262-aarch64-unknown-linux-musl.tar.gz"
      sha256 "46b5b3d193549b5c00a964cf12b6245d14cdf6c63c511cb0cb8cadda8f15149a"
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
