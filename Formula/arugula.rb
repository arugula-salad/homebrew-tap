# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.329"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.329/arugula-0.70.329-x86_64-apple-darwin.tar.gz"
      sha256 "cf04457c7e5d4daa95d6bd8cea1390eb0374d0f325133c8774d1a44a8d229f40"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.329/arugula-0.70.329-aarch64-apple-darwin.tar.gz"
      sha256 "aa7b827b026d621022e7eb3d2f033642a0d3eb913206998f7ff087830d9ab006"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.329/arugula-0.70.329-x86_64-unknown-linux-musl.tar.gz"
      sha256 "fd79c80e06d0c5c6bd8548ab31b90d24f005d1f64289bf9292244f5381548c4e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.329/arugula-0.70.329-aarch64-unknown-linux-musl.tar.gz"
      sha256 "faffdbdb91737a988d290b0dd324da086d94393764290986773d542f1642b064"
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
