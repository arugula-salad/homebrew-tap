# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.396"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.396/arugula-0.70.396-x86_64-apple-darwin.tar.gz"
      sha256 "6adce62cedf2e2f224117b6a5d9c553764ba071fc776b5342b016fff8b36740d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.396/arugula-0.70.396-aarch64-apple-darwin.tar.gz"
      sha256 "c93bc01d36b2eba594a2846ddfefb3f39ed64a7a8b94ce8247b64f48ceddc016"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.396/arugula-0.70.396-x86_64-unknown-linux-musl.tar.gz"
      sha256 "af1313d1a96365063b501d50d3ff5a02f52d826806182bec3d22a5c4e2133776"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.396/arugula-0.70.396-aarch64-unknown-linux-musl.tar.gz"
      sha256 "07831814d71061269ea2fb4e9870ea66c990f05ffefaddb64222539172ea60d6"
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
