class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.5.0"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.0/passhold-0.5.0-macos-arm64.tar.gz"
      sha256 "00012fa67fb8e15a23f47ddf68917eb7c1f3a1631264e3fad8335c199fe4bbfc"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.0/passhold-0.5.0-macos-x64.tar.gz"
      sha256 "358ccdf12069649553f4ecf0d0e97de4500700ca9f4c89857cca7d29c18d5c3f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.0/passhold-0.5.0-linux-arm64.tar.gz"
      sha256 "31ebff62675bd87ef73846518285acd6e20dec91c9e59968449eb27f4a76bc12"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.0/passhold-0.5.0-linux-x64.tar.gz"
      sha256 "d0ee12f6131de57983a9c87b82e377a61f5ef77f34a9cea2704393837f51ec5f"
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
