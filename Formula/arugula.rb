# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.368"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.368/arugula-0.70.368-x86_64-apple-darwin.tar.gz"
      sha256 "f7afeef7bac7345902c2ce7ee4006a0f94bece559667db5753b54852de056d32"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.368/arugula-0.70.368-aarch64-apple-darwin.tar.gz"
      sha256 "28ff58c13988a0e943608f96c1754dadeeaab614b5d2fdbebb6eb06cc514a2c6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.368/arugula-0.70.368-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d627c1ea765584c55e662232ea59fa2cf694f470106d8e60623d4256fbcd3135"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.368/arugula-0.70.368-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0e76c3849caf61fc04e8dad2811f0a0f77a44880f86bfb521dccc414ebceb1be"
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
