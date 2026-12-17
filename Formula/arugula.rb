# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.351"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.351/arugula-0.70.351-x86_64-apple-darwin.tar.gz"
      sha256 "42139f780b201e68813325517ed116645a9d44c755b3ce3cfda951c6bbbc6a8a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.351/arugula-0.70.351-aarch64-apple-darwin.tar.gz"
      sha256 "bc0e8ec816d37692df49468b755558da1ed512ab2194ba2e88d6dbb8828632f0"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.351/arugula-0.70.351-x86_64-unknown-linux-musl.tar.gz"
      sha256 "31805824a66f01790d18bee26ee30ebe73f90bcc8240eccc8f2a591004184b61"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.351/arugula-0.70.351-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8b6e8c320f1bb4f3130fafb6483c5b9bfebfd71b95c3d0cc3c3a959b95f16131"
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
