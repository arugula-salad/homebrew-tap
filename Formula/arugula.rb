# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.203"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.203/arugula-0.70.203-x86_64-apple-darwin.tar.gz"
      sha256 "a397fa7aea2a62eedc05e0ee3bfd0db9fa1ee94d6d6fdac39241c8114ef91ea5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.203/arugula-0.70.203-aarch64-apple-darwin.tar.gz"
      sha256 "f1de489eed443ac2c2a3b7626cc808907cee9e36cfcaa06d95418783db113f10"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.203/arugula-0.70.203-x86_64-unknown-linux-musl.tar.gz"
      sha256 "5faa15c9dbdcfb00ad4d19e3f2941d286c519757c303938333c1230c93750c51"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.203/arugula-0.70.203-aarch64-unknown-linux-musl.tar.gz"
      sha256 "dda68e08e69e99ae00249fdd3db407dbdcc302a0b073f6ae721438b910531224"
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
