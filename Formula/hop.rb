class Hop < Formula
  desc "Jump to registered project directories from bash, zsh or PowerShell"
  homepage "https://github.com/RoTorEx/hop"
  version "0.9.0"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.0/hop-macos-aarch64.tar.gz"
      sha256 "21e4968105a0be2ebad6770f6c85aafa740724a92477699b68d59f41619a1943"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.0/hop-macos-x86_64.tar.gz"
      sha256 "96aa5570bbb4a8c34dc1b76facb54e53db4d559c24ceee7e8d80241ae801f26f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.0/hop-linux-aarch64.tar.gz"
      sha256 "d92c7013efe18909ce17326ce64bd0aab0703eebb46a14840334a553c3ebcb9c"
    end
    on_intel do
      url "https://github.com/RoTorEx/hop/releases/download/v0.9.0/hop-linux-x86_64.tar.gz"
      sha256 "5afdc0251e69128815bc2eeb382bc9aefad3ca63814d1c289e397b0409af9d31"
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
