class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.0/zori-v0.6.0-aarch64-apple-darwin.tar.gz"
      sha256 "3323651bc862d0b0f855551183ed0184a87b63ac2fbcdd61f73363002c19a1af"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.0/zori-v0.6.0-x86_64-apple-darwin.tar.gz"
      sha256 "26e2f76283142bf21c157d0ebef4617cd758cf4d3e3174302eec83a2d31b000b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.0/zori-v0.6.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dae973fd76fdd5b40c4a0470d536b33bc5451e3bdf13aabcd1a846682ef7e576"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.0/zori-v0.6.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "5c409b21b488991f230940af02df0fdafb831319d28ffbcfb2223b887ee8b0e0"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
