# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.282"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.282/arugula-0.70.282-x86_64-apple-darwin.tar.gz"
      sha256 "c4d11c83be810e92da9534dff14da77c1f760e2dab31c747e740df0e0ac55137"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.282/arugula-0.70.282-aarch64-apple-darwin.tar.gz"
      sha256 "63702ae2ea55f23b4318480ee9536f9335fd00c496c59e37cd4b7a6be72658e4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.282/arugula-0.70.282-x86_64-unknown-linux-musl.tar.gz"
      sha256 "2f760a4317310cf248bf2424005d99e815213d3921dc699347b2dda5cb273573"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.282/arugula-0.70.282-aarch64-unknown-linux-musl.tar.gz"
      sha256 "3d5a40a6b3528f1286e6d538615307c2258b15d876ab1ce89acdc830659eddcf"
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
