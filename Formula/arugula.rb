# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.169"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.169/arugula-0.70.169-x86_64-apple-darwin.tar.gz"
      sha256 "153e18756f7d69594e925d9d73ba86024b0affba970b99b384cb92aa53fc7dc8"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.169/arugula-0.70.169-aarch64-apple-darwin.tar.gz"
      sha256 "7cac0c4c0ba19ed8d7be82da842847848ddd49d1f3dc6006cfd4f0604aa1a9df"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.169/arugula-0.70.169-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1527f20b129957ed1285943676e70812ed2807e7cfdfdb85d86db1beb9b2ff7a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.169/arugula-0.70.169-aarch64-unknown-linux-musl.tar.gz"
      sha256 "72e5b36046279f1e8091919c2d8eebc75a86ccbeb4e956b8d5058048f92f1a0a"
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
