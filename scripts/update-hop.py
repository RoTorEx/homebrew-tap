#!/usr/bin/env python3
"""Regenerate Formula/hop.rb from the latest stable Hop release."""
import hashlib
import json
import os
import re
import sys
import urllib.request
from pathlib import Path

REPOSITORY = "RoTorEx/hop"
FORMULA = Path(__file__).resolve().parent.parent / "Formula" / "hop.rb"
# Homebrew supports 64-bit macOS and Linux only, so the ARMv7 archive is not used.
PLATFORMS = {
    ("macos", "arm"): "hop-macos-aarch64.tar.gz",
    ("macos", "intel"): "hop-macos-x86_64.tar.gz",
    ("linux", "arm"): "hop-linux-aarch64.tar.gz",
    ("linux", "intel"): "hop-linux-x86_64.tar.gz",
}

TEMPLATE = '''class Hop < Formula
  desc "Jump to registered project directories from bash, zsh or PowerShell"
  homepage "https://github.com/{repository}"
  version "{version}"

  on_macos do
    on_arm do
      url "{macos_arm_url}"
      sha256 "{macos_arm_sha}"
    end
    on_intel do
      url "{macos_intel_url}"
      sha256 "{macos_intel_sha}"
    end
  end

  on_linux do
    on_arm do
      url "{linux_arm_url}"
      sha256 "{linux_arm_sha}"
    end
    on_intel do
      url "{linux_intel_url}"
      sha256 "{linux_intel_sha}"
    end
  end

  def install
    bin.install "hop"
  end

  def caveats
    <<~EOS
      Hop changes directories through a shell function. Add this line to
      ~/.zshrc or ~/.bashrc:
        eval "$(hop --shell-init)"
      Then create ~/.hop/config.toml:
        hop init
    EOS
  end

  test do
    assert_equal "Hop v#{{version}}", shell_output("#{{bin}}/hop --no-color --version 2>&1").strip
  end
end
'''


def request(url, accept="application/vnd.github+json"):
    headers = {"Accept": accept, "User-Agent": "homebrew-tap-updater"}
    token = os.environ.get("GH_TOKEN")
    if token:
        headers["Authorization"] = f"Bearer {token}"
    with urllib.request.urlopen(urllib.request.Request(url, headers=headers), timeout=60) as response:
        return response.read()


def sha256(asset):
    digest = asset.get("digest") or ""
    if re.fullmatch(r"sha256:[0-9a-f]{64}", digest):
        return digest.removeprefix("sha256:")
    return hashlib.sha256(request(asset["browser_download_url"], "application/octet-stream")).hexdigest()


def main():
    release = json.loads(request(f"https://api.github.com/repos/{REPOSITORY}/releases/latest"))
    if release["draft"] or release["prerelease"]:
        sys.exit(f"Latest release {release['tag_name']} is not stable")
    tag = release["tag_name"]
    if not re.fullmatch(r"v\d+\.\d+\.\d+", tag):
        sys.exit(f"Unexpected release tag {tag}")
    assets = {asset["name"]: asset for asset in release["assets"]}
    fields = {"repository": REPOSITORY, "version": tag.removeprefix("v")}
    for (system, cpu), name in PLATFORMS.items():
        if name not in assets:
            sys.exit(f"{tag} has no {name}")
        fields[f"{system}_{cpu}_url"] = f"https://github.com/{REPOSITORY}/releases/download/{tag}/{name}"
        fields[f"{system}_{cpu}_sha"] = sha256(assets[name])
    text = TEMPLATE.format(**fields)
    FORMULA.parent.mkdir(exist_ok=True)
    if FORMULA.exists() and FORMULA.read_text() == text:
        print(f"Formula already at {tag}")
        return
    FORMULA.write_text(text)
    print(f"Formula updated to {tag}")


if __name__ == "__main__":
    main()
