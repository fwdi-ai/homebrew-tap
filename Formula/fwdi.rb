# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.1"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.1/fwdi-darwin-arm64"
      sha256 "81532951ed8c62394829c43d02edeb29d80a2f9852c9f0736304717953340493"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.1/fwdi-darwin-x86_64"
      sha256 "22aab520c05b2886b98f11b7111a8b102077fc70b68f11badea034503b2b18c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.1/fwdi-linux-arm64"
      sha256 "b933828d5c99d5f484f799aebfeeb2401f61fb463aca133d1448e04fadd23cb3"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.1/fwdi-linux-x86_64"
      sha256 "b7742e80ea7461b422c70316a349f6e5422b5fc1227a6477f55005b7a0e3d9fb"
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
