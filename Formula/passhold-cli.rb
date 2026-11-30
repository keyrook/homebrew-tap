class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.6.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.1/passhold-0.6.1-macos-arm64.tar.gz"
      sha256 "7f6688c92e84fc72883962e351208a22267e04705a313d5660858bca16e447a6"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.1/passhold-0.6.1-macos-x64.tar.gz"
      sha256 "6b3a7f02bc349506e8d1a8ec5568eb7391729d7f6b241a491321f021e46b89a3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.1/passhold-0.6.1-linux-arm64.tar.gz"
      sha256 "d13cb79ad2e83b4f0ebb31a57e1e87e1e52e5342a4f291d732dcf13ecf77fd0b"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.6.1/passhold-0.6.1-linux-x64.tar.gz"
      sha256 "f1a44d9b3259967cd83d511f8254909f35f60e8bbcb68c9ef3ba64edc5db6624"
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
