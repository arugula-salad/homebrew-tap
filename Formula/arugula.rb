# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.352"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.352/arugula-0.70.352-x86_64-apple-darwin.tar.gz"
      sha256 "c5739de52780bfa2c84d6a52ec77f1a0ef9fe0fba7da0c33693b39c387529019"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.352/arugula-0.70.352-aarch64-apple-darwin.tar.gz"
      sha256 "bdfd81d0fe1c5c0118c48e40190acbf01293f8d86ba76aef7e32178464e649b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.352/arugula-0.70.352-x86_64-unknown-linux-musl.tar.gz"
      sha256 "483e074ab090bf342a53bb3f170a131b14d641745e3f271a5aec78c1450ee0f6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.352/arugula-0.70.352-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2f58bb3ae548a6555865f8dd31ad217c2192f4ae9ed0d7d51f2bced44ed0e3c7"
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
