# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.7"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.7/fwdi-darwin-arm64"
      sha256 "69c9dd9a37c11cd14f50feaf1aa7d8100e1a163a458b7fb75e673586c57d20a8"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.7/fwdi-darwin-x86_64"
      sha256 "4cd2275419fbc8a445d656e932fd979da22fa90aeddfb26e891fdaaaed74e6dd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.7/fwdi-linux-arm64"
      sha256 "9a4d8f7d72a96b9f91132d337368acdd55a9147ef14ecca1333691094b5c2cb3"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.7/fwdi-linux-x86_64"
      sha256 "dc625ae6a8965527014b330d200853aeb3cdad9f112e576c01757e00eabc0edd"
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
