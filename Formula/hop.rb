class Hop < Formula
  desc "Jump to registered project directories from bash, zsh or PowerShell"
  homepage "https://github.com/RoTorEx/hop"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.1/hop-macos-aarch64.tar.gz"
      sha256 "291d3b7a5bab3493a07b4ad10619842cf4e85feffda60e7d7c81db8792085aa3"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.1/hop-macos-x86_64.tar.gz"
      sha256 "49e44d6cbdce5b163e7ea7d8aaf5306e19fcbc37768f669ed5ac3852e118218b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.1/hop-linux-aarch64.tar.gz"
      sha256 "f464a947dd386267d7dede7105a22248c77e9cff9ef4722fb78ed942336e2587"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.1/hop-linux-x86_64.tar.gz"
      sha256 "19781baa8ca996d6f2a216849648a5eb35c6dcb1fa1741a08a8addc44b9610de"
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
