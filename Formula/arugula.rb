# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.186"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.186/arugula-0.70.186-x86_64-apple-darwin.tar.gz"
      sha256 "e744b0d7a42a6d35f61fa9d0be5bded21b2792b0a76f221d777025d0498d5aad"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.186/arugula-0.70.186-aarch64-apple-darwin.tar.gz"
      sha256 "4fdc7ed572e4e9ed67fcfced4224d929159c40714e578f72d95613a411ff6657"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.186/arugula-0.70.186-x86_64-unknown-linux-musl.tar.gz"
      sha256 "28bdfaacbf94aaea8c8cc03522ebd24a8258c76b1e094343816551526f07b23e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.186/arugula-0.70.186-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fc69d9dcac30b48e21f4ae3fac97d3e9115ae214b8fb340b15155d044ea5faef"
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
