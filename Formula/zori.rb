class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.4/zori-v0.7.4-aarch64-apple-darwin.tar.gz"
      sha256 "be79b64a613a950103e2331d7bda40e517ca6a0dd0c405819ad334aa68979edd"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.4/zori-v0.7.4-x86_64-apple-darwin.tar.gz"
      sha256 "99d5309c24c04988d322308ed6d4fd08199b17482e128e49b4e817db3597d844"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.4/zori-v0.7.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "18abcf63c6ba415816bfedcf7d846568c4f4f81ef03ecf4c78b14b8f78106f14"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.4/zori-v0.7.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7de32e3a753f3dc395daffeaf8eef99bec424c0eb8e9c984da2f7bb36641baa4"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
