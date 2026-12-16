class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.2/zori-v0.7.2-aarch64-apple-darwin.tar.gz"
      sha256 "82a5ff2f0d538fcd3d6ecb6dd907a88568bb588e28acc1ce3950bbfe3f2aba7f"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.2/zori-v0.7.2-x86_64-apple-darwin.tar.gz"
      sha256 "0de9f30e92fc2885a632b19a23beda7040cc14ca6e263a3d3a6a1dd6904063cd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.2/zori-v0.7.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "274b1d4a7380cd46f8dae673637d2916ce93571b37870c180d31fe7046157aa8"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.2/zori-v0.7.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cebce94401dffc7586c221f5f7d0033a74afdfac21782e8169d0b3f163aa0848"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
