# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.245"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.245/arugula-0.70.245-x86_64-apple-darwin.tar.gz"
      sha256 "af1c99209a0e1c5f12ba9127767ecad4a98986bd42b5e7745070aad3f5d77ee6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.245/arugula-0.70.245-aarch64-apple-darwin.tar.gz"
      sha256 "cb3863f2f57582ebe0f5decab97ea2f446ba249c5642367e4b9ca9e92d603886"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.245/arugula-0.70.245-x86_64-unknown-linux-musl.tar.gz"
      sha256 "207ea9dcf0f8d650a953fc0091d54a3999ce5e4025b99e0d8844a6dd470a4c52"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.245/arugula-0.70.245-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dc600d33157132eb92a2832ad8d614ea71c902c5a2417d8909fe60e6884e552a"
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
