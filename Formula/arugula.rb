# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.167"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.167/arugula-0.70.167-x86_64-apple-darwin.tar.gz"
      sha256 "ccfdb2cd21c32f5adbbddfa9031067e27bb092b8666fcebe222e544051f6b3a6"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.167/arugula-0.70.167-aarch64-apple-darwin.tar.gz"
      sha256 "9ea2017601db13bfd5cafee870632cc25d1037a46267039d2bfe94b192d2afe6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.167/arugula-0.70.167-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d633efb60cb1b5008c1b35ccc0f6d09e30cdb9ca67450cbdedb0a2264332ff75"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.167/arugula-0.70.167-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f9a17917cf6e560c025a2e320611f14eb472993cf177e595833cd1bd87b751eb"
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
