class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.0/zori-v0.7.0-aarch64-apple-darwin.tar.gz"
      sha256 "e8d1c5709f5ba7aed3482bfd1b9e01898434dd6a384783088e6b94c6245e149a"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.0/zori-v0.7.0-x86_64-apple-darwin.tar.gz"
      sha256 "296a8c2940ad5eafa7126799684fc5ef530cbda8db0604b7294690875177d773"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.0/zori-v0.7.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a17e460e4d7fc1c35628cb44afebe43ec40b47597a638ea9a73bfb530046d8e0"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.0/zori-v0.7.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1d062d41778793ce9ce2c6c795cf21489f84b4e482b86c9f3493c03ebfee18b5"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
