# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.2.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.2/fwdi-darwin-arm64"
      sha256 "a5b5b68645dba509b26d9a9f33350f17b469414174956d4ed66944f740c9d43b"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.2/fwdi-darwin-x86_64"
      sha256 "3d5d3adbbefde26457c6ce0a8d8962d6a0802a064223d4f35d68dabea66ded8c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.2/fwdi-linux-arm64"
      sha256 "954b830bff0de7c0d055d5c183520b09eb2d426ea91c85d28ca8aa467e978e4e"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.2/fwdi-linux-x86_64"
      sha256 "850fbee47f16ac48eeba7901f0c12e4c1ff48331b10e809573c642994ec19af8"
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
