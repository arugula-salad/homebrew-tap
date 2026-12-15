# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.328"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.328/arugula-0.70.328-x86_64-apple-darwin.tar.gz"
      sha256 "29e5f6586bca2018220ed032080305048ae8e2f034575ca1c3d4d7db9d7a02e5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.328/arugula-0.70.328-aarch64-apple-darwin.tar.gz"
      sha256 "e08e2c855e49ec57df69300d7b12b4da3448cf9e137d6b0476c7c785fda2f1d7"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.328/arugula-0.70.328-x86_64-unknown-linux-musl.tar.gz"
      sha256 "0c0fdb7c26be5dd7103c8410d8137a72204698093a7f0ad139f302f591d4b1f9"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.328/arugula-0.70.328-aarch64-unknown-linux-musl.tar.gz"
      sha256 "83209ea9a06af2f7c6dfc848d2fa9e57249832f6251bbae746ce12c4a283d1c4"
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
