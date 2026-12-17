# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.353"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.353/arugula-0.70.353-x86_64-apple-darwin.tar.gz"
      sha256 "f0a1f1675d35414338832cff3a4a33ba77b8210f3c12a8861a475b06c9c0997d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.353/arugula-0.70.353-aarch64-apple-darwin.tar.gz"
      sha256 "45f86069ad8df012ca91ade8447ab49cbe5dc076d487c93152c787fd6b9c7f75"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.353/arugula-0.70.353-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3883e8b815c6bc24b45c55ecf29d0d5741c49a22c7bc35418ddeb04b9f0c9b41"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.353/arugula-0.70.353-aarch64-unknown-linux-musl.tar.gz"
      sha256 "23b98943b6432a9c9406872afdd795c06ab7705f10044eb9675ba7197a96b14b"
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
