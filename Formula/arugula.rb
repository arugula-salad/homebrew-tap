# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.290"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.290/arugula-0.70.290-x86_64-apple-darwin.tar.gz"
      sha256 "4d17b4a90616d10929790acd216d035139527eb96e41d9af254f13a7e1000afc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.290/arugula-0.70.290-aarch64-apple-darwin.tar.gz"
      sha256 "3c090749e10f6218ce969b3922857717be72ffcb2823b39f65d48514ee86fc81"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.290/arugula-0.70.290-x86_64-unknown-linux-musl.tar.gz"
      sha256 "b9728421f88875c7c16cc28324576ec3d464521ddd48566acdd94418f1735e5d"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.290/arugula-0.70.290-aarch64-unknown-linux-musl.tar.gz"
      sha256 "69433a9fa0c4bf1dac85bae4a4640f5f79a779c3ca83e3d690f3034f482625cd"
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
