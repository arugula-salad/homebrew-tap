# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.382"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.382/arugula-0.70.382-x86_64-apple-darwin.tar.gz"
      sha256 "c776d8be7f0ed6742b28399e191b54010f60074ec20850eb99b3ac9c58bd7ae7"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.382/arugula-0.70.382-aarch64-apple-darwin.tar.gz"
      sha256 "58243b7363488e8f0706b9bc22c2f611a983c60f6e4a495122cba27c3a3f47dd"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.382/arugula-0.70.382-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4dfe14a11947f5932ba8ca90f0a4e07df38ef5ee505cf21654b88194b1d2dd2a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.382/arugula-0.70.382-aarch64-unknown-linux-musl.tar.gz"
      sha256 "c020b8fb43254c0fe011bfa812c9ca4397d30d9b091f0542eb1cc081421d9ea7"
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
