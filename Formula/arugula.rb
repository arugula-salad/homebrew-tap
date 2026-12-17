# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.354"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.354/arugula-0.70.354-x86_64-apple-darwin.tar.gz"
      sha256 "7b02e96366dd7c56af4e1976c957282b254b83cb6cd99143c5ff4a253d6fc589"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.354/arugula-0.70.354-aarch64-apple-darwin.tar.gz"
      sha256 "d3d1309511b7b9b608690ac31b3b21b9ecefae6a93a241e71b4bc22aee651f9f"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.354/arugula-0.70.354-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b40ca6daebaec4c572dc1b5ebef404c881fdc9c9299ac7ce5792d18c2ae28a9b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.354/arugula-0.70.354-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1e72a93dae59cd2e343a53bab1ebd214ac43f48478db604cbd07b01514321914"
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
