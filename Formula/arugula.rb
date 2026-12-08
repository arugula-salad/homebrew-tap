# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.260"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.260/arugula-0.70.260-x86_64-apple-darwin.tar.gz"
      sha256 "aa46ba2961c8ebc7f14255dc9171499068776a5197f97e824fe2277ad114914e"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.260/arugula-0.70.260-aarch64-apple-darwin.tar.gz"
      sha256 "26c734aa43f04c18d409aac2627acc072dd343e10caa1902edd1b250cef4ef07"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.260/arugula-0.70.260-x86_64-unknown-linux-musl.tar.gz"
      sha256 "1ffbc07c0cd0c59926076c0402fca6914177aff89daf88aa86c50cd8cb2cb8ea"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.260/arugula-0.70.260-aarch64-unknown-linux-musl.tar.gz"
      sha256 "e59982acb32875135ae8f019250c5bf8518eed1e836eda0c4df4357645793d74"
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
