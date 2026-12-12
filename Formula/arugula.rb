# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.308"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.308/arugula-0.70.308-x86_64-apple-darwin.tar.gz"
      sha256 "1bdb26111971031da8e9f3f1fd8d7a31d07bbbb1899a6ef02d0827eff64b5009"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.308/arugula-0.70.308-aarch64-apple-darwin.tar.gz"
      sha256 "866ed3963f66bb1fd4c54faca002673607a2c5d4f425404ef99cb666fab9306d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.308/arugula-0.70.308-x86_64-unknown-linux-musl.tar.gz"
      sha256 "77ff3897cabb34fb8e5a94343c7230f2e97ab686b13c57ed4b7ef896f9a67726"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.308/arugula-0.70.308-aarch64-unknown-linux-musl.tar.gz"
      sha256 "290fce688985b42772449281b81c544e17a999815599d634459395751940fbe8"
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
