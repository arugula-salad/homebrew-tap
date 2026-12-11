# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.289"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.289/arugula-0.70.289-x86_64-apple-darwin.tar.gz"
      sha256 "8cb9fada3d53a2a477e25c98899f951180bc8b1da92c40507fcac9cb82ade3d6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.289/arugula-0.70.289-aarch64-apple-darwin.tar.gz"
      sha256 "eb32d8ec2cebdd932e4102e7282810f64efc43dcb89a20bc27d4c5016f0e31ed"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.289/arugula-0.70.289-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25a6688962652f4c9aa90a74b40632df7a7887fccde31b201c218bf41a8b2d04"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.289/arugula-0.70.289-aarch64-unknown-linux-musl.tar.gz"
      sha256 "d8a721c1ada89eafae1cdbe0e0e2e3b996b75571f65ecd38e6fa3171a2236cf7"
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
