class Hop < Formula
  desc "Jump to registered project directories from bash, zsh or PowerShell"
  homepage "https://github.com/RoTorEx/hop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-macos-aarch64.tar.gz"
      sha256 "63abb3b2e54f0ddeea14dd0809a9f993f5bc16671885aa6a0f9b26d78cc87f11"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-macos-x86_64.tar.gz"
      sha256 "0a1ba726559fd255bdbc24133d5a85964d09e7f9cf5139f33645255ff91ef131"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-linux-aarch64.tar.gz"
      sha256 "14e752819c61d49e631e5e446b320b9db7ef7ffe6ad565323ecf0b9681eab478"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.2/hop-linux-x86_64.tar.gz"
      sha256 "53799b79b79cc6223ad5662012cd524e17c67c0748000904940a7a764fcabafe"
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
