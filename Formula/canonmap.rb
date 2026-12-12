class Canonmap < Formula
  desc "CI-verified state graph, MCP server, and screen map for Markdown contracts"
  homepage "https://github.com/RoTorEx/canonmap"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/RoTorEx/canonmap/releases/download/v0.1.0/canonmap-macos-aarch64.tar.gz"
      sha256 "caa484f80f101cdf831235d0c25db23d96d46b19420e3259dda7e0a15ab7e365"
    end
    on_intel do
      url "https://github.com/RoTorEx/canonmap/releases/download/v0.1.0/canonmap-macos-x86_64.tar.gz"
      sha256 "a6edb5f81aad3d915b01748537dc3cb0cf5c32309ba4bdc1378cac4842b7fba0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/RoTorEx/canonmap/releases/download/v0.1.0/canonmap-linux-aarch64.tar.gz"
      sha256 "3b1ff9c8e39ff2eea3f3635dfda270e152955105fa01260a6825280d2a14fbee"
    end
    on_intel do
      url "https://github.com/RoTorEx/canonmap/releases/download/v0.1.0/canonmap-linux-x86_64.tar.gz"
      sha256 "d87fdb1b7aa6b7ebfa86af21e6c75adce7ec440b468c0e70445d9c48457eae83"
    end
  end

  def install
    bin.install "canonmap"
  end

  test do
    assert_equal "canonmap #{version}", shell_output("#{bin}/canonmap --version").strip
    system bin/"canonmap", "init", "--root", testpath/"demo"
    system bin/"canonmap", "check", "--self-test", "--root", testpath/"demo"
  end
end
