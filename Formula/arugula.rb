# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.267"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.267/arugula-0.70.267-x86_64-apple-darwin.tar.gz"
      sha256 "5d070ddfa7938fb6faeb6deb9d022ed021ac800cb81bbd2047077c36622c1ca3"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.267/arugula-0.70.267-aarch64-apple-darwin.tar.gz"
      sha256 "caf7f10cceed0faa4195e5e455f626918ece9f727284b3225fa7b81464f963b2"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.267/arugula-0.70.267-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9acf8f1f5567232f37d7b385cbc41953ad054b3a45ff4f346ae3bb1a7314cd7a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.267/arugula-0.70.267-aarch64-unknown-linux-musl.tar.gz"
      sha256 "21d9994a6a91d7fe05cb8aa67c112b161eb7bc86854062c701e8c7b1c52bb9fa"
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
