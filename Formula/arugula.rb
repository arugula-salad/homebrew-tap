# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.310"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.310/arugula-0.70.310-x86_64-apple-darwin.tar.gz"
      sha256 "87428e8d2828995035bfc8811881718f2b7bb423d2ea3d67fc0def89805747e5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.310/arugula-0.70.310-aarch64-apple-darwin.tar.gz"
      sha256 "6abe967d78e7ba90ecc0babd2ec327b55c79ee49d6c36767aa92782d0ff4bec3"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.310/arugula-0.70.310-x86_64-unknown-linux-musl.tar.gz"
      sha256 "d65899f92f49a838fc0a6fc89fd404d55ef667c52cc62b042f67210b6fdeb120"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.310/arugula-0.70.310-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f5c14f2df94a7027a6a8c179d13abc2c79a6aa8117674dd2f1631f27ede6b249"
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
