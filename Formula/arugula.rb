# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.229"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.229/arugula-0.70.229-x86_64-apple-darwin.tar.gz"
      sha256 "795dd1bc3fab7aec0363d835aa61bab20745320113774c7455dca58fecfbee4d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.229/arugula-0.70.229-aarch64-apple-darwin.tar.gz"
      sha256 "f8703fc26f3d8405c14a42697a8529c1bba814ccd50b119664bcf062b2b23057"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.229/arugula-0.70.229-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25373327708494bc2fd55da05473d91c7e6e1d86900972479547bcdcd6755ac0"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.229/arugula-0.70.229-aarch64-unknown-linux-musl.tar.gz"
      sha256 "15795b4afe1545947c167bd6ee70edfe9c66fe9c55483c029612276f6c152680"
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
