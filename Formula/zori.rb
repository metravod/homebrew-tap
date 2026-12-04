class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.3/zori-v0.5.3-aarch64-apple-darwin.tar.gz"
      sha256 "3387790d0bb3147db101e530475f1d09dd7e934a7bb2c0dfafe7d48cafdba4ef"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.3/zori-v0.5.3-x86_64-apple-darwin.tar.gz"
      sha256 "78833dc919ff28fdb6a48ec3e2d8c8d56d115424b35e2c742b4d76bf19d63a05"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.3/zori-v0.5.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b612469517ab927592f32e2c9503f47b2416c3bd3e8d1949b7fd396401ff0fb4"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.3/zori-v0.5.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3e674d3dea6b6e7da909e008711db71efa56813552869c55d253bc9206524e2e"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
