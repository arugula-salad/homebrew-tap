# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.176"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.176/arugula-0.70.176-x86_64-apple-darwin.tar.gz"
      sha256 "6ba3219d935fbb28e8e8a3a1b1e277699d4ea259ebfaeb67dd7100939436e71a"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.176/arugula-0.70.176-aarch64-apple-darwin.tar.gz"
      sha256 "2711ca2bab03d5fd9e553931a9b0da662a30494dd3a35a330ea4d4927ebcc023"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.176/arugula-0.70.176-x86_64-unknown-linux-musl.tar.gz"
      sha256 "ecc5d4dee4ddfaa1dd551381f37e0ad4e1453b9c9d02769792fa5a4f59822081"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.176/arugula-0.70.176-aarch64-unknown-linux-musl.tar.gz"
      sha256 "f882f244aa1ecc68c8be4f589d2e3cdd1841c17094179e23d66af31597786888"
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
