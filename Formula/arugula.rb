# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.241"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.241/arugula-0.70.241-x86_64-apple-darwin.tar.gz"
      sha256 "0f7db33fcdc36e21fc9ac8d92cae09c715334bda3ce746c87358f2b01b053b70"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.241/arugula-0.70.241-aarch64-apple-darwin.tar.gz"
      sha256 "2414059c7de662bb3e03d2fcfe0369934ab48a97e1fea363660757a3da23fdfa"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.241/arugula-0.70.241-x86_64-unknown-linux-musl.tar.gz"
      sha256 "55a2fe354a24512f3b2d3cdb7c9b43233b4e740127778e3c602f5d29af78052a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.241/arugula-0.70.241-aarch64-unknown-linux-musl.tar.gz"
      sha256 "406e202198265024ecc2a1dd5e2a58a33effada5da648bb166f9032907d6245e"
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
