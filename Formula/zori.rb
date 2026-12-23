class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.3/zori-v0.8.3-aarch64-apple-darwin.tar.gz"
      sha256 "0c71feaa33469eb85eeea85e5f686521a7873f2845210a13e2e33662c41a3234"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.3/zori-v0.8.3-x86_64-apple-darwin.tar.gz"
      sha256 "d3538ca457cffea75abe39193578b265ce6fc0b9094eaf1b8f156bf5745ded18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.3/zori-v0.8.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "414da63f4d501b8110e3bfb05a224f308e403e52ecfe69c4d68ac43da084dd99"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.3/zori-v0.8.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c1e99228396cd8b51a9ce839d068db796ee50ada6eec5d99ee8becccdf5722db"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
