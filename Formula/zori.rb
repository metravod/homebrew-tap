class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.2/zori-v0.5.2-aarch64-apple-darwin.tar.gz"
      sha256 "65618cad833b296f9e9cf3241e75c6c78ba145de930a0ab84945029657640992"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.2/zori-v0.5.2-x86_64-apple-darwin.tar.gz"
      sha256 "d40f99545bb3ea46db930f734b9651f8fd8e52fbef213d327a36d30bebd5165c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.2/zori-v0.5.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "50d49026c8364e28b0b8a871cf2b42b9dd4104ac0dc2344ce378577234e241ec"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.2/zori-v0.5.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7d1fbd87a358528854e62995780248595be4222703409ccaac773fb71a9b65a"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
