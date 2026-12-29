# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "0.3.3"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.3/fwdi-darwin-arm64"
      sha256 "91c4872807866b552e8de8162552c254e5a22ac09d8ed15fe6e3e9de3d8d0396"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.3/fwdi-darwin-x86_64"
      sha256 "b5208f4c4655f012d6568654a760310718f59bdbdd92a16e2583d83ccd9902f3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.3/fwdi-linux-arm64"
      sha256 "d0b829bdbc23006e6dce321edfc03b7ce589a99f9dfd67d4638d70b2c2abeab8"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.3/fwdi-linux-x86_64"
      sha256 "048e3f794e8da7c3b2bae77692c39a09e8fb6c6df4174f1503c97f5156de27c4"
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
