# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.187"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.187/arugula-0.70.187-x86_64-apple-darwin.tar.gz"
      sha256 "b18104b3ee0cf62015e88262fd89dadab5d1549605d9c5a33999cfb5ddf31585"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.187/arugula-0.70.187-aarch64-apple-darwin.tar.gz"
      sha256 "1c4f2af8d613107c137a2819680a7fcfcef6574efd79a2ad0f3adcf2ced9b8ad"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.187/arugula-0.70.187-x86_64-unknown-linux-musl.tar.gz"
      sha256 "8b7c503bf611bcfc954c5c3103513cd5d7fabb0de0d219a637c95d6447bf13cb"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.187/arugula-0.70.187-aarch64-unknown-linux-musl.tar.gz"
      sha256 "718ee5315f34efcf6762afd492f3389da18e101963ce39114da979ae29935ac7"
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
