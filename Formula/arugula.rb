# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.314"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.314/arugula-0.70.314-x86_64-apple-darwin.tar.gz"
      sha256 "a07e327ebb1881d0422a5913741a5f22b764c670d1843d188dda3a67b6ee1c81"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.314/arugula-0.70.314-aarch64-apple-darwin.tar.gz"
      sha256 "2d0c50cea48d3782a1e0cab5370ee2386cf9a128a17fa06b131522b182aa3320"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.314/arugula-0.70.314-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e656f913d46e6412e8f7d3df95e57be59f6b3688f2ea8a04ee4a6985d3a947b7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.314/arugula-0.70.314-aarch64-unknown-linux-musl.tar.gz"
      sha256 "58d86dd444a1e72856bcbb73ed443d6240e120accd8e90fd227a3e9c6690561a"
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
