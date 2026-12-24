#!/usr/bin/env python3
"""Render Formula/fwdi.rb deterministically from a fwdi-rs release version and SHA256SUMS file."""

from __future__ import annotations

import argparse
import re
from pathlib import Path

REQUIRED_ARTIFACTS = (
    "fwdi-darwin-arm64",
    "fwdi-darwin-x86_64",
    "fwdi-linux-arm64",
    "fwdi-linux-x86_64",
)
SHA256_RE = re.compile(r"^[0-9a-f]{64}$")
VERSION_RE = re.compile(r"^[0-9]+\.[0-9]+\.[0-9]+(?:-[0-9A-Za-z.-]+)?$")


def parse_sha256sums(text: str) -> dict[str, str]:
    digests: dict[str, str] = {}
    for raw_line in text.splitlines():
        line = raw_line.strip()
        if not line:
            continue
        parts = line.split()
        if len(parts) < 2:
            continue
        digest, name = parts[0].lower(), parts[1].lstrip("*")
        if SHA256_RE.match(digest):
            digests[name] = digest
    missing = [name for name in REQUIRED_ARTIFACTS if name not in digests]
    if missing:
        raise ValueError(f"SHA256SUMS missing required platform binaries: {missing}")
    return digests


def render_formula(version: str, digests: dict[str, str]) -> str:
    clean_version = version.lstrip("v").strip()
    if not VERSION_RE.match(clean_version):
        raise ValueError(f"Invalid semantic version: {version!r}")
    tag = f"v{clean_version}"
    base_url = f"https://github.com/fwdi-ai/fwdi-rs/releases/download/{tag}"
    return f'''# typed: false
# frozen_string_literal: true

class Fwdi < Formula
  desc "Official Forward Intelligence native CLI"
  homepage "https://www.forwardintelligence.ai/docs/rust-sdk-and-cli"
  version "{clean_version}"
  license "Apache-2.0"

  on_macos do
    on_arm do
      url "{base_url}/fwdi-darwin-arm64"
      sha256 "{digests["fwdi-darwin-arm64"]}"
    end

    on_intel do
      url "{base_url}/fwdi-darwin-x86_64"
      sha256 "{digests["fwdi-darwin-x86_64"]}"
    end
  end

  on_linux do
    on_arm do
      url "{base_url}/fwdi-linux-arm64"
      sha256 "{digests["fwdi-linux-arm64"]}"
    end

    on_intel do
      url "{base_url}/fwdi-linux-x86_64"
      sha256 "{digests["fwdi-linux-x86_64"]}"
    end
  end

  def install
    binary = Dir["fwdi-*"].first
    raise "Expected downloaded fwdi release binary" if binary.nil?

    bin.install binary => "fwdi"
  end

  test do
    version_output = shell_output("#{{bin}}/fwdi version")
    assert_match version.to_s, version_output
    doctor_output = shell_output("#{{bin}}/fwdi doctor --offline")
    assert_match "ok", doctor_output
  end
end
'''


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--version", required=True, help="Release version (e.g. 0.2.2 or v0.2.2)")
    parser.add_argument("--sha256sums", required=True, type=Path, help="Path to release SHA256SUMS file")
    parser.add_argument("--output", default=Path("Formula/fwdi.rb"), type=Path, help="Formula output path")
    args = parser.parse_args()

    digests = parse_sha256sums(args.sha256sums.read_text(encoding="utf-8"))
    rendered = render_formula(args.version, digests)
    args.output.parent.mkdir(parents=True, exist_ok=True)
    args.output.write_text(rendered, encoding="utf-8")
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
