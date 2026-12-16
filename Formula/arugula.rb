# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.334"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.334/arugula-0.70.334-x86_64-apple-darwin.tar.gz"
      sha256 "50c49f1a56260ff8822cfd896bd77f0680b9b796a08340af5f38a30bd1a01599"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.334/arugula-0.70.334-aarch64-apple-darwin.tar.gz"
      sha256 "3e21bdc99992da9b96cf2a6c27151ddf49e24ad2b787a2604c3e496697c9771d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.334/arugula-0.70.334-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4226b3f39c9f3c020a3972c4d6ee38afe0109a7c0c3607d6bca64083a523c4aa"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.334/arugula-0.70.334-aarch64-unknown-linux-musl.tar.gz"
      sha256 "ec28813a8fb2455e4141da01a7654a31da9da7a3962af680225649046c0aae3c"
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
