# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://fwdi.ai/docs/cli/overview"
  version "0.3.9"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.9/fwdi-darwin-arm64"
      sha256 "746b92fcb7d6be8a7285e972f349524a4971427e574ec2936a6c27ab58a09bfc"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.9/fwdi-darwin-x86_64"
      sha256 "52a50e94f38679308745a43a0b3cd087365fc343b27b7212c048a0921847915c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.9/fwdi-linux-arm64"
      sha256 "f632a090cde88cc477ae464dc71ff39582700856cbc7a1e0487ea159b03efd15"
    end

    on_intel do
      url "https://github.com/fwdi-ai/fwdi-rs/releases/download/v0.3.9/fwdi-linux-x86_64"
      sha256 "b6e36121707649aa70db487e5c1ad2aa3327c055cbcf1d8b61922ef60cee2881"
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
