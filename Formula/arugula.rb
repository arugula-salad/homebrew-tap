# The Arugula formula, which each daemon release commits to the
# arugula-salad/homebrew-tap repo through chant's homebrew target
# (release/daemon/chant.config.ts). Don't edit the copy there.
# `scripts/release formula` puts the version in the tarballs' names, and
# chant fills in the version, each tarball's URL and its SHA-256.
class Arugula < Formula
  desc "Terminal multiplexer whose sessions outlive the window, the daemon and the reboot"
  homepage "https://arugula.io"
  version "0.70.258"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.258/arugula-0.70.258-x86_64-apple-darwin.tar.gz"
      sha256 "294546ca100acc3ac413af2df82b285ede39f7d46891b435ba644f7e493b08cc"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.258/arugula-0.70.258-aarch64-apple-darwin.tar.gz"
      sha256 "be6d81853603d938d20fc9dfcb02824e5d19c16b7e3f704c1bee87a6ced1cd1e"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.258/arugula-0.70.258-x86_64-unknown-linux-musl.tar.gz"
      sha256 "f12b286d833d500f1ac6f01d32093899e22671ead97212bc0b981c0fc0ccaa8b"
    end
    on_arm do
      url "https://github.com/arugula-salad/arugula/releases/download/v0.70.258/arugula-0.70.258-aarch64-unknown-linux-musl.tar.gz"
      sha256 "91baf3effbd17229f8a245100acfde9d89d2c3135c9b63624c0d2d45d41cae3e"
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
