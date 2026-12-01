class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.7.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.0/passhold-0.7.0-macos-arm64.tar.gz"
      sha256 "da2a1503bc028a162cefe2952034929d2bee18e2afe64a250adce1b82a1a3b89"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.0/passhold-0.7.0-macos-x64.tar.gz"
      sha256 "001cc1fa8953c101c594bc1a08a46a9316927400e67a8552bca087cd2226a8a4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.0/passhold-0.7.0-linux-arm64.tar.gz"
      sha256 "4f5275fb3fa1eb7e3757d47b66f5b95471b670f9de937ede0fbedcbd519db34e"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.0/passhold-0.7.0-linux-x64.tar.gz"
      sha256 "5a2d874e180a77a277f461e130bcf165e245ae5a2f51ab3e79218fe1c8b32aac"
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
