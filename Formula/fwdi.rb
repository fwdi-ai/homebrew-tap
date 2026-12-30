# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.6"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.6/fwdi-darwin-arm64"
      sha256 "5d530759cbbd2f3ef342f9d49ac76817e97c17ef6d390379f1a1f44c1c91013e"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.6/fwdi-darwin-x86_64"
      sha256 "0f308c55616d465d8137520cad2ee58b1183313e601db413c1704301edd72cb2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.6/fwdi-linux-arm64"
      sha256 "708380cc79b90a6df93a8c42b48308adf751b2705817175e24e01ea385d111ab"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.6/fwdi-linux-x86_64"
      sha256 "bc0caa20d2384cfb5575501e918cedf166b20d24b4211c7b490d271b640fd58d"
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
