class Hop < Formula
  desc "Jump to registered project directories from bash, zsh or PowerShell"
  homepage "https://github.com/RoTorEx/hop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-macos-aarch64.tar.gz"
      sha256 "708d9ff2f4eac0478674fdb020b2f4c0b0a2d12d3d65b0f1ec80d7dbda8eca9b"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-macos-x86_64.tar.gz"
      sha256 "241735b7f2d705561b01951d56128f0e69a0720dcdc479dc9913a89c7b68f4ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-linux-aarch64.tar.gz"
      sha256 "930ad5eb1308d79f622e2535f6a6348ccddbc92875de8b5d94b0e038c8f9c0e1"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-linux-x86_64.tar.gz"
      sha256 "411e7a1889634e6aa2e9e25d6a5367cc31627a5bcc646a9647cddb9d58ab8d53"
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
    assert_equal "Hop v#{version}", shell_output("#{bin}/hop --no-color --version 2>&1").strip
  end
end
