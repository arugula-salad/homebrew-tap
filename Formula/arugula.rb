# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.359"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.359/arugula-0.70.359-x86_64-apple-darwin.tar.gz"
      sha256 "7331fe8ee08754d72822f69734be5481793c7541ee94a0af34465061916d6817"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.359/arugula-0.70.359-aarch64-apple-darwin.tar.gz"
      sha256 "b359cfa53cf49a37b3524db8b64c0bc045266365ed4a08d5d95233ea393b6ed6"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.359/arugula-0.70.359-x86_64-unknown-linux-musl.tar.gz"
      sha256 "42ab4c8e114aca80cf4be18f4099e043d0926b4290181c1ef4ba2debcd8664a4"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.359/arugula-0.70.359-aarch64-unknown-linux-musl.tar.gz"
      sha256 "fe6ab9757dadacb06b55fe1d9262a18193d034dbf721d105be0860e677c21308"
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
