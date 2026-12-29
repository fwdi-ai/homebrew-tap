# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.2"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.2/fwdi-darwin-arm64"
      sha256 "835bd12962ef35ae3032215b4866588946f57f0387ef22ef75d65930fc26ab10"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.2/fwdi-darwin-x86_64"
      sha256 "5995c80adc80973960dfbc65600b7ed51805a3b13bbad36a0573cb8dcf9708da"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.2/fwdi-linux-arm64"
      sha256 "87e56090f89fb3d1f84ab068392670db5dba527eddaf9c54acba92e610c9cb2d"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.2/fwdi-linux-x86_64"
      sha256 "89cd5548065e003d0811145befc44f890a4266f4b522a256aa1b5b846fd675a1"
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
