# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.2.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.3/fwdi-darwin-arm64"
      sha256 "497e3062bf20c4d41ef899bc9f8669c0f4df8d8c7ee9eeafd3bf6a87dcab85d4"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.3/fwdi-darwin-x86_64"
      sha256 "5461806538d1292973b8c588a1e82314993b8b976f456a810d85bc5df17aa268"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.3/fwdi-linux-arm64"
      sha256 "0a2f745dd60e996502923db7e8fabba3e523778d8bded7787a1911f49e42b5bb"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.2.3/fwdi-linux-x86_64"
      sha256 "b3b55a3075ce8bad10ac4df177fd50df831edfea506f2dc8b8161a2b0af8c3a2"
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
