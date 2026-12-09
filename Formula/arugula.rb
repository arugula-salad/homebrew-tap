# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.266"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.266/arugula-0.70.266-x86_64-apple-darwin.tar.gz"
      sha256 "93517895c138fa3fd3e78149888ffa36f22abb42bc452ca470de88b66647e6c3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.266/arugula-0.70.266-aarch64-apple-darwin.tar.gz"
      sha256 "648232e3ea758932f9db6cf16e0e12350a8e28e80e6d27c8a6ebbcd49cadf192"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.266/arugula-0.70.266-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9498e5eed3ed016ed9d953e393bfb6cd4187711f776eb976e5d2c534d19264b6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.266/arugula-0.70.266-aarch64-unknown-linux-musl.tar.gz"
      sha256 "98ff9d4d02eb0c6727e01a611502a2f71c3118439f9951f550f8bb42091ba660"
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
