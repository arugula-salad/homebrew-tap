# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.274"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.274/arugula-0.70.274-x86_64-apple-darwin.tar.gz"
      sha256 "0a53ede8583dec38ddb46c2fce44851e526add842a4346eb0a1a0df60f03e587"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.274/arugula-0.70.274-aarch64-apple-darwin.tar.gz"
      sha256 "d65bb38d2932ba2cf55c456249f28726ace9034ddecb75220f756b4344ad8902"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.274/arugula-0.70.274-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c7fb9fed06e278a85f373ab3a62425a3b78f95e8c696fb4e2d4f5748195b643"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.274/arugula-0.70.274-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2756f2ff2d7cded7758f47fe14bbe505262f902afa28e1d1cb17b8c1a4823eab"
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
