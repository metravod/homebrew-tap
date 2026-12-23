class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.4/zori-v0.8.4-aarch64-apple-darwin.tar.gz"
      sha256 "c72cf526ac0faf71e38ee3456eccffd670461b64ceea8044bc72bcd80ff89c39"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.4/zori-v0.8.4-x86_64-apple-darwin.tar.gz"
      sha256 "9961f7c281b108e051c033921872962a5a189c8e419f0eee2f7417218e3d3d9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.4/zori-v0.8.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "52fcedc47125500a62ba354526c409c27d69debdb7cc90f5c54435c6977c7d93"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.4/zori-v0.8.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "d7c62a7ae2587d7430bff5113143afdfd9f360b608a598eb415b7183e3acce0b"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
