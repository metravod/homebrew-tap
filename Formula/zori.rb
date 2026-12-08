class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.6/zori-v0.5.6-aarch64-apple-darwin.tar.gz"
      sha256 "6c4b7ba6444a50e85e324e2c686e9ab3d09ccb5b5a49d7cf1befd5fae7ddb1e5"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.6/zori-v0.5.6-x86_64-apple-darwin.tar.gz"
      sha256 "5658cbe72881eb00b30c3f93a003353e0d88e814d281c62c199aa0ad946d6f0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.6/zori-v0.5.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "124d6b56d4f4fe9b9287ef0965cd3b4032bc699120d32694a8d915d0329e9461"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.6/zori-v0.5.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "cf93d513d2ad2a6e846d104ed4eca7878f5b5597ae3ba96d2aeccab551125224"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
