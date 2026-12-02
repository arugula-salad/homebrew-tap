# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.205"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.205/arugula-0.70.205-x86_64-apple-darwin.tar.gz"
      sha256 "3fee3fb1c92cd160b6c31befd20c906191fe0c8f3041866929f78cc4bc9793a5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.205/arugula-0.70.205-aarch64-apple-darwin.tar.gz"
      sha256 "4e5b059f60cedf4a3bdad8e1bbe79ae5cf4142c2627a1672756277b9adfdeedf"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.205/arugula-0.70.205-x86_64-unknown-linux-musl.tar.gz"
      sha256 "91dc764d53808a15a19362fe2fbbb7ad4f348fcedc736d4bf97e618505bcba29"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.205/arugula-0.70.205-aarch64-unknown-linux-musl.tar.gz"
      sha256 "0ef6dde0dd2b63e6a11b603a67ba94263e7934e0da69442b8bbb3790802ee566"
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
