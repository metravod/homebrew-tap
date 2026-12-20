class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.8/zori-v0.7.8-aarch64-apple-darwin.tar.gz"
      sha256 "14e9d501256f825b5d5b01a97b17636326b87b9f0300a10449aeeaa71cec152d"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.8/zori-v0.7.8-x86_64-apple-darwin.tar.gz"
      sha256 "b365afbbae7095dd2234d74a6a24a8c73dce9941e96b158011cb87f15b4cd2cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.8/zori-v0.7.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "34b1676af175411bb794a960ecedefc6ad9ad87dbde4d58722bea651d03ff1b1"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.8/zori-v0.7.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3eb69d91d26a38407b7f9c01cb4c0e78444a390d1b9b5ad9916d6b0474099feb"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
