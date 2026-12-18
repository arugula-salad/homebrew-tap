# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.362"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.362/arugula-0.70.362-x86_64-apple-darwin.tar.gz"
      sha256 "e739e5542df639327aa72af4591b1075c9d879e76e9a502d3d34b2a0a5ec5cee"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.362/arugula-0.70.362-aarch64-apple-darwin.tar.gz"
      sha256 "0a0d100b8ebd6c9f656c1bbf38de7156773d98a779304c5071a41d27ab8ec8f2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.362/arugula-0.70.362-x86_64-unknown-linux-musl.tar.gz"
      sha256 "a85981b2da821c452fa9310e92be612b8d564a44498cef9a701dc7b9dfe223b7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.362/arugula-0.70.362-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1711022727cb7b09611609b1633969a2c0bbe80aa0657ee4303eb2426520ea71"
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
