class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.3/zori-v0.7.3-aarch64-apple-darwin.tar.gz"
      sha256 "39b15971cf84e5bfb81ab525b188b28522289ee273e58def4aaffbbe17e69059"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.3/zori-v0.7.3-x86_64-apple-darwin.tar.gz"
      sha256 "c20159fe59805c7eab7147428c4f5427b243ff6ee6b6a203f1b11139e6782f5f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.3/zori-v0.7.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4a0435966507ca11f1e5f002f0d70a38a4d850350fbf4f49835fe5bd18af7f24"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.3/zori-v0.7.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "88a08a61e64d11112e09d71a7e0c344297c27a0285c8816e7f5c6dd2626093f4"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
