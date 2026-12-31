# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.386"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.386/arugula-0.70.386-x86_64-apple-darwin.tar.gz"
      sha256 "5ac12fba1f718324130e0e8cd478a74810bb98b84b136c4c8b94e2b064239670"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.386/arugula-0.70.386-aarch64-apple-darwin.tar.gz"
      sha256 "e9f9151072242182beadf8f68ddbf14dc4ff613474345aded27ae1e332146e50"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.386/arugula-0.70.386-x86_64-unknown-linux-musl.tar.gz"
      sha256 "e1df74f10d68a7cd79f31605a2bfbfe2c2952a59fe167f8bf397d257a9612b57"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.386/arugula-0.70.386-aarch64-unknown-linux-musl.tar.gz"
      sha256 "106dbfe0e821acc5be5926a2b861a770dae8ff0a350316fdef6d7cac3ea2637c"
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
