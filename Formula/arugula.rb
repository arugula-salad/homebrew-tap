# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.330"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.330/arugula-0.70.330-x86_64-apple-darwin.tar.gz"
      sha256 "411680d85335871eec6878c577ed0ced9ef4acb74f63e871d74872ff3f6641e4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.330/arugula-0.70.330-aarch64-apple-darwin.tar.gz"
      sha256 "facea0a18d7a396a0cbb1b2f70800d489bd22facfe220e8093ba3d16d40a8fa5"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.330/arugula-0.70.330-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9b7d3dc533323062f11b429e3f7b0d56400e44a3f6eb64978899e6f03bbe6ded"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.330/arugula-0.70.330-aarch64-unknown-linux-musl.tar.gz"
      sha256 "674b6b825354f571d5b49939317326e89137f6fb9317c0361fa3f5f2d51099f6"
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
