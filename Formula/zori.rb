class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  version "0.4.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.0/zori-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "ef75fde275c71371aa6987ac589088b4b8cfc218dffde0830563cc274fbac05b"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.0/zori-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "bb30ad4c2d7c02ca4eeebf03490a1c0d81a854beba26398df87edace3ce91fe8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.0/zori-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74df0208838f37690c83215faf0670418897320d75ccf9e23b6d9e7a139a2730"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.0/zori-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fcfa41e3e97526050ca08231a889296f18eb07ebb89f059831cf577706a2148b"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
