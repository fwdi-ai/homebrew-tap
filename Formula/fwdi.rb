# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://fwdi.ai/docs/cli/overview"
  version "0.4.0"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.4.0/fwdi-darwin-arm64"
      sha256 "4532f9c876e53df27017022b316b02424228ca1c8b493227910797eb50c56083"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.4.0/fwdi-darwin-x86_64"
      sha256 "10160c3dfae71e34d43a9c0e6a1a5f95367c84199c18b2fb9c3676a435b93f34"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.4.0/fwdi-linux-arm64"
      sha256 "201e9be55e933054a4de544984e6457fac742787a518f76cd05cc2dfa08b54c8"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.4.0/fwdi-linux-x86_64"
      sha256 "e0a7965bf94b3f779782b332faafee9b43dc45c49e5c5cfe73922d6af5755045"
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
