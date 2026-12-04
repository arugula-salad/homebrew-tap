# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.230"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.230/arugula-0.70.230-x86_64-apple-darwin.tar.gz"
      sha256 "e79c2335cdf2d8dfbe588753eee86d7c96d2d401465182a68ed6abc962feb668"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.230/arugula-0.70.230-aarch64-apple-darwin.tar.gz"
      sha256 "c2471c685116aae2dac384df3ff5f35c89dc65d1acca0964c79512104e8a426d"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.230/arugula-0.70.230-x86_64-unknown-linux-musl.tar.gz"
      sha256 "bed59f7611dbceb404dbec01846773d138006b9c00d61df992dc8c585b0ab81c"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.230/arugula-0.70.230-aarch64-unknown-linux-musl.tar.gz"
      sha256 "977ca7e4ad8d15fbe3db0446a2ff13ccd5cb649a54e4b55de096e311353e4e49"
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
