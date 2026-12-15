# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.326"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.326/arugula-0.70.326-x86_64-apple-darwin.tar.gz"
      sha256 "5bf64a34fe7e3a3f9a9943000905e0a03ce646ab2ebc7075aada919a60bdcd41"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.326/arugula-0.70.326-aarch64-apple-darwin.tar.gz"
      sha256 "dbc47f2e2fdd6261c3a439cfe004657b7923c0eae6024e2459442547b6d8ec9a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.326/arugula-0.70.326-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b5a343c54429a9cb1098e9594696356d0b371dfa3490e6f4de00fd9a80e92d2"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.326/arugula-0.70.326-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e56991d02537ae351bf6ddd60c4b5f079db7f8f7eb34fdb85948d9e373c59d23"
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
