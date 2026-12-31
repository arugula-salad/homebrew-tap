# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.383"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.383/arugula-0.70.383-x86_64-apple-darwin.tar.gz"
      sha256 "3e2f07e5fae96a08436bd83fd137d412e8c142d2cc527763d5aafc19f71d6e10"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.383/arugula-0.70.383-aarch64-apple-darwin.tar.gz"
      sha256 "08650cd1acd57dd1e7ac048180434dae70e22943cb032e3dca2941eb66837e8e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.383/arugula-0.70.383-x86_64-unknown-linux-musl.tar.gz"
      sha256 "7e2c66acc73cb49837491cedfdadc9aa1f4327933390114170117281764574ab"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.383/arugula-0.70.383-aarch64-unknown-linux-musl.tar.gz"
      sha256 "61527b55385063d9026f6fe370de2ed1bf8a99771ef6b993752d7f4330e3df78"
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
