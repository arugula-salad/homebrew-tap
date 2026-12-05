# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.240"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.240/arugula-0.70.240-x86_64-apple-darwin.tar.gz"
      sha256 "16ee02f6adf0fb845531c36eec8299eb0a73d70d2e5e45eb08de11bc66413d9d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.240/arugula-0.70.240-aarch64-apple-darwin.tar.gz"
      sha256 "db4893d926861700c7b4e5dcf0f0e7c81373675961904de132179158d598f3da"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.240/arugula-0.70.240-x86_64-unknown-linux-musl.tar.gz"
      sha256 "51d2c98705c18a774d93e45c7f8366919814f65120c5cc1ee0010fefa9425788"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.240/arugula-0.70.240-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e47eece0f4884598ea2fb619657fe24c6363108f975260a16e9f6eb5758635c"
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
