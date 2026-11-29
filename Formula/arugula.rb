# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.173"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.173/arugula-0.70.173-x86_64-apple-darwin.tar.gz"
      sha256 "dbd9765c9176ffca0942bd4603e02f8f669a229b54fe2f77f964a9e984ddd701"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.173/arugula-0.70.173-aarch64-apple-darwin.tar.gz"
      sha256 "48d9ff6bdab1411f54f445d7d44fc1fac1d02a6405835a700c6b6e5ab108502b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.173/arugula-0.70.173-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1f213ef90caa4350cb684a102049a328f35a86bf4cd0714b4c296ccd0d9e4e77"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.173/arugula-0.70.173-aarch64-unknown-linux-musl.tar.gz"
      sha256 "b437d6da4332cfc515ac81b80e48eda2325b382759bfae3b849c1f45dbe34674"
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
