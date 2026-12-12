class Canontree < Formula
  desc "CI-verified state graph, MCP server, and screen tree for Markdown contracts"
  homepage "https://github.com/RoTorEx/canontree"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.1/canontree-macos-aarch64.tar.gz"
      sha256 "80f5aa0d75e28997554d1f08bb41c79d19d500941aba42c5a70251f1b9f6425d"
    end
    on_intel do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.1/canontree-macos-x86_64.tar.gz"
      sha256 "54d4d862446c46a8a8656e5b9fe9380e53efdbd0993ab3af46d248b97641f6ad"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.1/canontree-linux-aarch64.tar.gz"
      sha256 "1976ce6c2a1cd3c5d9af15fbf8955a05c89d947e0f6280cdc2a23871b85f1ef1"
    end
    on_intel do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.1/canontree-linux-x86_64.tar.gz"
      sha256 "7ac0461a0eaded445462878029f31763b04796f6dfe47c1ac2f08978e07c3f34"
    end
  end

  def install
    bin.install "canontree"
  end

  test do
    assert_equal "canontree #{version}", shell_output("#{bin}/canontree --version").strip
    system bin/"canontree", "init", "--root", testpath/"demo"
    system bin/"canontree", "check", "--self-test", "--root", testpath/"demo"
  end
end
