class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.11/zori-v0.7.11-aarch64-apple-darwin.tar.gz"
      sha256 "fd75c7b7011157a74eae9bc2f2518d2e47a8b684a978ae0e549df32981fdf3dc"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.11/zori-v0.7.11-x86_64-apple-darwin.tar.gz"
      sha256 "de725997068e989c94b12e76f88b82f12d0f2e4c338d087b1928f5d99627a356"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.11/zori-v0.7.11-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "8a44361e158dd1f42f01b370b70aff5727b1b3bbc1ce693475d888fbcad5e97b"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.11/zori-v0.7.11-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "634484b4891ae8a1faf7174b50797bc9e1e6c85e5caa628b81a116cb2d6aecb1"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
