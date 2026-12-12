# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.309"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.309/arugula-0.70.309-x86_64-apple-darwin.tar.gz"
      sha256 "c2000c2f776d6b110c7a6c6341db78c8df3571522ea4bc0d79c96f919c48004f"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.309/arugula-0.70.309-aarch64-apple-darwin.tar.gz"
      sha256 "832d10cf8053862bc532a4ec747815179a64426475c0bb815af8fd19085b9740"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.309/arugula-0.70.309-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1c4fa68988f451fa6fc5b0b8459ec24895e7b0e7ac8b1d98d1de7f1c355ce152"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.309/arugula-0.70.309-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1f7e2f0f23909be14b4fc0ae6cd256c07e8357a8d405cabce01d5ce5c9f22678"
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
