class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.6.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.0/passhold-0.6.0-macos-arm64.tar.gz"
      sha256 "b8b7fa0b33b4f113e4d5243d4f71fe02c292b492309ebb754a9af3bf574ce3c3"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.0/passhold-0.6.0-macos-x64.tar.gz"
      sha256 "6c3490cb4e0b486f2bb6d550d90a2640a3c2bcddf18b0b0a4c1876e61c89ab80"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.0/passhold-0.6.0-linux-arm64.tar.gz"
      sha256 "7846d7af92bc4aac66b3e30469b3fdbd4c591190fac29fb490d800d85c07179f"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.0/passhold-0.6.0-linux-x64.tar.gz"
      sha256 "fc773bafd31e79ea93f594ad866355bb93fc306f519ec81d7186ef844ea54d1c"
    end
  end

  def install
    bin.install "passhold"
    # The program is Node.js's too, whose licence goes with every copy.
    prefix.install "LICENSE", "LICENSE.node.txt"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/passhold --version")
    assert_match(/^.{32}$/, shell_output("#{bin}/passhold generate --length 32").strip)
  end
end
