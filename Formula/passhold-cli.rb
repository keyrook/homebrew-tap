class PassholdCli < Formula
  desc "Password manager in a terminal: secrets for scripts and an SSH agent"
  homepage "https://keyrook.com/passhold/"
  version "0.5.1"
  license "GPL-3.0-or-later"

  on_macos do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.1/passhold-0.5.1-macos-arm64.tar.gz"
      sha256 "47c15042e3696a1e40fc27ad4af62a977c050fce4ebc590839a0e00c851959b2"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.1/passhold-0.5.1-macos-x64.tar.gz"
      sha256 "ab8cbc970466a9c3b3cda5ea42db6e7e12d387a746a481ab419152160738247c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.1/passhold-0.5.1-linux-arm64.tar.gz"
      sha256 "7c6a4f097abc69558240920cb0d2d46a1fd26d1a460eaab6dc1e4d1477e1f1d0"
    end
    on_intel do
      url "https://github.com/keyrook/passhold/releases/download/cli-v0.5.1/passhold-0.5.1-linux-x64.tar.gz"
      sha256 "fa171429b8df922474609be271f5519a52e73b0bf48d5933ad2cef2dbae53cd7"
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
