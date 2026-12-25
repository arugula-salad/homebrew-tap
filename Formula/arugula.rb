# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.377"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.377/arugula-0.70.377-x86_64-apple-darwin.tar.gz"
      sha256 "9da23b2f5a51608e85092707dfa305ea971e80c3493d3c65e5b534f212626953"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.377/arugula-0.70.377-aarch64-apple-darwin.tar.gz"
      sha256 "69e550f28c3d6159ecdfd695c5989731f652874a27fe50ebdcb3c120801000d3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.377/arugula-0.70.377-x86_64-unknown-linux-musl.tar.gz"
      sha256 "37c9244309f41580d28b3a3d483f239230badb50695227a16ddbc06b2d03d94a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.377/arugula-0.70.377-aarch64-unknown-linux-musl.tar.gz"
      sha256 "8728fe375c62b324c25a37e7ded07c90db6f81d75c2360dcab4de3fa5a1173e5"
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
