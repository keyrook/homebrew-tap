class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.7.2"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.2/passhold-0.7.2-macos-arm64.tar.gz"
      sha256 "221169380570676835c8956add664e2da795a15ecbcd000f328d138c9c261910"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.2/passhold-0.7.2-macos-x64.tar.gz"
      sha256 "38200183894918d7ee9aa6d8bf7d492ddb6e73509f8d976581bc8780a6664e77"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.2/passhold-0.7.2-linux-arm64.tar.gz"
      sha256 "61a1d45a987bd5b9c7bc0ab5e42a52cbd0b5424545ccad85c8ba786112136520"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.7.2/passhold-0.7.2-linux-x64.tar.gz"
      sha256 "75df8fd9f00124d1dde8cc8fae1b3dd7025758f2dc4820d708cf0eeab38f1605"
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
