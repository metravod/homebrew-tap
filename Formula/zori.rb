class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.1/zori-v0.6.1-aarch64-apple-darwin.tar.gz"
      sha256 "711d0c34f18d79a08a2fac642c0eeb6d397c6916ca4e0c57f15535dca5a59856"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.1/zori-v0.6.1-x86_64-apple-darwin.tar.gz"
      sha256 "71d4485aa99a78a8d947dcda405d8d63d78262e28fbf66755d1b02f2998eb5b4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.1/zori-v0.6.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "30318f81dd9175dd580b90a8a77e4293b91e906efe2645912574cfd3de6d7974"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.1/zori-v0.6.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "37c3b94e749a551ac95466e30de39243d628f35166286a1dafcf264c2a4c719e"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
