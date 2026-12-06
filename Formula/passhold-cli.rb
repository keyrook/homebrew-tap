class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.7.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.1/passhold-0.7.1-macos-arm64.tar.gz"
      sha256 "96f19e57af0f67a05ecd7ab4fca38c32663e596888514f1773b0a136261a5254"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.1/passhold-0.7.1-macos-x64.tar.gz"
      sha256 "f0f3362f0ef78b7ec3afce9289041f554c19efc998c7bcd42f2f091bf64d8ea1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.1/passhold-0.7.1-linux-arm64.tar.gz"
      sha256 "47025b7dfeb69676b8a2765b96cf5a5ccaaa3c4f2a80eab6178f0f8385395c95"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.1/passhold-0.7.1-linux-x64.tar.gz"
      sha256 "02bcdaa858697a9e27c3dcd477263de3928784e38dba61fddb5f35f039f78b0a"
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
