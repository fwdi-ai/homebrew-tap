# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.8"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.8/fwdi-darwin-arm64"
      sha256 "48fbccad4d671b2336fdd246c275018f6588707bb5d608ad164eeffce4c70ca0"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.8/fwdi-darwin-x86_64"
      sha256 "95554447060345510828b1381705fb31c65e0e43f89aee82bb521bacdafcf636"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.8/fwdi-linux-arm64"
      sha256 "bc7e944707f96ec82bd6f37524112bc2db80b8634d5966ba5aa85dd2e9e2b190"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.8/fwdi-linux-x86_64"
      sha256 "7ffd556271a0fd206066483eda306dcaada43e60aa641686cc8dfa24e6a74183"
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
