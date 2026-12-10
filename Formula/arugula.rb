# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.284"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.284/arugula-0.70.284-x86_64-apple-darwin.tar.gz"
      sha256 "743759848720388ad1afd3ff04fe6b074c866699bfdc4b0c2359fd6ebd60426d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.284/arugula-0.70.284-aarch64-apple-darwin.tar.gz"
      sha256 "cf61135580086f35b2fe2ee4549ca2ffbceae9f67230edcd01040be525562b5b"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.284/arugula-0.70.284-x86_64-unknown-linux-musl.tar.gz"
      sha256 "81f5ea413a145a3ce8952961474fa0fc2611ccda24d59a0dc0e6b64817b89150"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.284/arugula-0.70.284-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8492ae1028e0b1203ebbb01a256955de7c7341b5aad747ed368e0a5fdeb516e1"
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
