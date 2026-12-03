# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.217"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.217/arugula-0.70.217-x86_64-apple-darwin.tar.gz"
      sha256 "6e4b78b69ce6b0c85dd4859d37604b3444fdb03374fa705d36ff885a8a447f96"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.217/arugula-0.70.217-aarch64-apple-darwin.tar.gz"
      sha256 "ba1a2556da4e3bdeef90d2eef9f96910c5fd8b903030e08e13bc891410cc186d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.217/arugula-0.70.217-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3ee12c252fdd6b42ee5535729271a465b31487b676e94c77c54eaf82f0406998"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.217/arugula-0.70.217-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3a2e255914cfe640ed5ebddb8eeb35481ea946e0cc8c12320f5515c93a5cb19e"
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
