class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.2/zori-v0.8.2-aarch64-apple-darwin.tar.gz"
      sha256 "130cfa03ad545ff0bcad2e5cfa6d888477cf4f80695e6e56a52b47ef7c358ddf"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.2/zori-v0.8.2-x86_64-apple-darwin.tar.gz"
      sha256 "2c72ae6b0ca2c418461e6b973d2fe06bf2bd1fbf61a561c77b33879e7c550814"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.2/zori-v0.8.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "ed856fae6b8ae59dd0d183e6830734013929a17070c8fd3bfafedc7350770ed0"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.2/zori-v0.8.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "89e9c8fff26b6e03f6304001a27b44a09093491465ad5e647e381ed88f6db8fd"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
