class Canontree < Formula
  desc "CI-verified state graph, MCP server, and screen tree for Markdown contracts"
  homepage "https://github.com/RoTorEx/canontree"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.0/canontree-macos-aarch64.tar.gz"
      sha256 "20f09004c3e7cff379c5de815ccd25552a9c3ac3cde345802929116d0c1e1718"
    end
    on_intel do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.0/canontree-macos-x86_64.tar.gz"
      sha256 "0fbe6361034c9e5b4702d49862319b27edd82cd19e2db8a0616af95782f92825"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.0/canontree-linux-aarch64.tar.gz"
      sha256 "2b281f279013565d8ce3c0f0649248f56df59387eba4f568cf5cc9f94a6d2b4f"
    end
    on_intel do
      url "https://github.com/RoTorEx/canontree/releases/download/v0.1.0/canontree-linux-x86_64.tar.gz"
      sha256 "18bcfb098cfa7bc730222af405755e7ed3dfd332d8e891dad807ddd5d827a285"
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
