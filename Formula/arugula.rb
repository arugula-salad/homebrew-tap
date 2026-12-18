# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.367"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.367/arugula-0.70.367-x86_64-apple-darwin.tar.gz"
      sha256 "cf734f9fc9d7dbfa3d220bb5fb07f9d6ce5265cf5ebaa362c7d55c467fc4fad5"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.367/arugula-0.70.367-aarch64-apple-darwin.tar.gz"
      sha256 "f5cead6db2f954c0f4edf5edc31561837551d787f99c768cef5c308312682e20"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.367/arugula-0.70.367-x86_64-unknown-linux-musl.tar.gz"
      sha256 "76b3cbd06e52a54a3102818bae1461b3ba566fc0f1fdeda2f9fe786a783e6f3b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.367/arugula-0.70.367-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5b45c729f7506b943d9ca7b95a0dc7a7838921147013b8ff39a452d9f0eac8b7"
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
