# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.281"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.281/arugula-0.70.281-x86_64-apple-darwin.tar.gz"
      sha256 "0c07f68782c198af4b72c92b75f25bcdcb52086a3ad21eb746f65612f76b6c3c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.281/arugula-0.70.281-aarch64-apple-darwin.tar.gz"
      sha256 "1cb319cebd47e8a6a49c6e82b85902ce662a9d98726678a183d893acdbe2ca0c"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.281/arugula-0.70.281-x86_64-unknown-linux-musl.tar.gz"
      sha256 "67b92a74367ad20192979e1f40a52365163764a17c86eee6b273c60faa83f4a9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.281/arugula-0.70.281-aarch64-unknown-linux-musl.tar.gz"
      sha256 "62848aacfaa99513ffeaca33abbb1c47dfed8242cf23b2d10bd41d01f076cec1"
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
