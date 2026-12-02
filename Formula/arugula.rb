# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.199"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.199/arugula-0.70.199-x86_64-apple-darwin.tar.gz"
      sha256 "223c1ba92ee02b936f67fc7ecd3a153632345a5111926f97c4e2c44940709f59"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.199/arugula-0.70.199-aarch64-apple-darwin.tar.gz"
      sha256 "bd60cb186ea4c543d72538996b7793b994378cd70c81825ef2ab171825d5065a"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.199/arugula-0.70.199-x86_64-unknown-linux-musl.tar.gz"
      sha256 "c38bc2652e3e4063c207278de6d97c3d6e2105cacbf17bb7c757adc0142e2b4b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.199/arugula-0.70.199-aarch64-unknown-linux-musl.tar.gz"
      sha256 "4cb2aefdca1d7046238ffc23cf69debd19991ea3310aa23dde8d7008b91dd87d"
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
