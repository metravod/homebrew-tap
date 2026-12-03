class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.1/zori-v0.5.1-aarch64-apple-darwin.tar.gz"
      sha256 "e7bdad29835cc2e4cea39f244855d9ca3f9587ff06ac3abd167a8943e9e85bcd"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.1/zori-v0.5.1-x86_64-apple-darwin.tar.gz"
      sha256 "bbaba0b1297dd62d09abb3f86dca7720f042122bdd3a2d31bf2c93274edd327b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.1/zori-v0.5.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b0776242223270f0701e6c39ebc4df43653292bee78fa5397f180c032d53ca07"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.1/zori-v0.5.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "01e1901dd89a4c592e7b9354aa03e9fa717977811838dcef3578207f3c7eabb7"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
