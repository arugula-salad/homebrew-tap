# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.342"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.342/arugula-0.70.342-x86_64-apple-darwin.tar.gz"
      sha256 "9eebe0057fd8d490314fc6f777f9fe216d94cf9f9a3e5bc3aa45b11f05ad8ad1"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.342/arugula-0.70.342-aarch64-apple-darwin.tar.gz"
      sha256 "8f839e5e6d3331aeb478f3b1827b536c3c8a37b26a3c7956892b3eb7c2cce6f5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.342/arugula-0.70.342-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d59a900eb9b84b50bfbe05d75707eb1a47749b8fdc2695e2040ad3d534229ca9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.342/arugula-0.70.342-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5732b0d46271ffd255d7a1e8d8fda81455a4e28abd7ecd3bdb0b77d2d6920008"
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
