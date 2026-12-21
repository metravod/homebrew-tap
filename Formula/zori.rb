class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.9/zori-v0.7.9-aarch64-apple-darwin.tar.gz"
      sha256 "b4f3f9678e795a2ebdcca66d73b186bd7d747f822c711615ee9757c4182a2a56"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.9/zori-v0.7.9-x86_64-apple-darwin.tar.gz"
      sha256 "d755fd432a9d2cd9bda90ff56b006bb9d363213ab75d9055f6439fb0d65d803b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.9/zori-v0.7.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "df7e2cccac93d8a6037560cbc0332cd17f534f20dcdc506c875a3f51a0fa1ab0"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.9/zori-v0.7.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "914ebbd46ae3906b59faa4345fd77e44904e557b21cdc3a213035cf455e204c0"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
