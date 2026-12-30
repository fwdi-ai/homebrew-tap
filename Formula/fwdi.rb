# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.5"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.5/fwdi-darwin-arm64"
      sha256 "2abfc28bb638f3e24efab49a6b97e85f20cbef386605a8d74047c4813de8cfb1"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.5/fwdi-darwin-x86_64"
      sha256 "e874c8ab53465aa33b4a5dc67b0aacef7e26e6fc24cdbecafd0a6bb5a74df923"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.5/fwdi-linux-arm64"
      sha256 "5db2ba064a5e20f76ba20d1d691eb0a930e7b4fb2d37da9705542e0b939c6476"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.5/fwdi-linux-x86_64"
      sha256 "e3c31a01bba263d0bfeb67f3d9547d1fbe3be171811b49ccfc08676c906ca37b"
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
