class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.4/zori-v0.5.4-aarch64-apple-darwin.tar.gz"
      sha256 "c03c4da6afb8dea5d09db564184bb1356963e4939dbef9774763d7e8c2b39aeb"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.4/zori-v0.5.4-x86_64-apple-darwin.tar.gz"
      sha256 "490e3994130a9e485ab8f1afafdb90f65f3f7cc59e05b65642e8f848090cf639"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.4/zori-v0.5.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "74de587844fdce169bda24cf9abc27f25df88b678f34df6a2c2cd7360f03a88f"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.4/zori-v0.5.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c9de32f36c90f448819be7599e685bc9481236dad8e67b92357e7279d937fd93"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
