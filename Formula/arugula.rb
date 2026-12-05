# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.238"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.238/arugula-0.70.238-x86_64-apple-darwin.tar.gz"
      sha256 "21f8352a26fdb9fe33df6bbac463c5371af621574266c4b01f9b500e7deef69b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.238/arugula-0.70.238-aarch64-apple-darwin.tar.gz"
      sha256 "2518a130ab803b41ce8fba96158c9a3271940b58bd369895a2e404c21caa0f40"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.238/arugula-0.70.238-x86_64-unknown-linux-musl.tar.gz"
      sha256 "98f80bca2a8eb1fdbb3bafe41d75148bd8b31615013a94a7a7648a22b01fc5d2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.238/arugula-0.70.238-aarch64-unknown-linux-musl.tar.gz"
      sha256 "877dd6bb4a45308915c2b6299b8dfbf91b159217b2ac1f79a2a96f7793d94cbc"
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
