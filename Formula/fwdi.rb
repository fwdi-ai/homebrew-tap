# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.4"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.4/fwdi-darwin-arm64"
      sha256 "05f6f96a1de7525fc87735e34742cf6a3515e27564007320cf0b858f404d3cc2"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.4/fwdi-darwin-x86_64"
      sha256 "26dbf19158f010e453e9fef33f62a68263952aac1c2ec6e31d9c84c98589da9a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.4/fwdi-linux-arm64"
      sha256 "517667288adc0ced9b940984a3de5b6d99ab7188088dc068236c890c185b6eed"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.4/fwdi-linux-x86_64"
      sha256 "51645ebaf03d070da9029d88ef884873e4b08db0fd11594a8a69394d24f2dd6d"
    end
  end

  def install
    binary = Dir["fwdi-*"].first
    raise "Expected downloaded fwdi release binary" if binary.nil?

    bin.install binary => "fwdi"
  end

  test do
    version_output = shell_output("#{bin}/fwdi version")
    assert_match version.to_s, version_output
    doctor_output = shell_output("#{bin}/fwdi doctor --offline")
    assert_match "ok", doctor_output
  end
end
