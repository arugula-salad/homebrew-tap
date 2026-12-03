# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.208"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.208/arugula-0.70.208-x86_64-apple-darwin.tar.gz"
      sha256 "7aa8b7fc2fa1f7ec6c837189f34aa97bb46f285864c6149cb241500ef1f6adb8"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.208/arugula-0.70.208-aarch64-apple-darwin.tar.gz"
      sha256 "0e14bc76daad246c30b22d117ff02bdabc8ae7f1caba008527e2b1455b2bf24e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.208/arugula-0.70.208-x86_64-unknown-linux-musl.tar.gz"
      sha256 "4930098e98a1f6da30d2bfd9cd4db9860e9d38dfcea43b714c54b11a58ca44dc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.208/arugula-0.70.208-aarch64-unknown-linux-musl.tar.gz"
      sha256 "9fe7ccf948c802a7cc2d84d834b6d8e6f711a4a3dd2af3b6f8b97a8e0e96104c"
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
