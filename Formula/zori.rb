class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.6/zori-v0.8.6-aarch64-apple-darwin.tar.gz"
      sha256 "4372877fff44f7e960378eabf8f5c243868b9dc0031d03508ae5d0d114296b84"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.6/zori-v0.8.6-x86_64-apple-darwin.tar.gz"
      sha256 "30cb4b33ce5c81d4e01e090a349a2497722694c2d27ee622c626b6536855cdd9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.6/zori-v0.8.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "11450b720687600c870b9408e2160453fde8e1f1492798920fcc1ff53b8803d3"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.6/zori-v0.8.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "2f01066e2259e3158db5718ad38f9ef43a97a66c4f0caf3e683711cd9f6db756"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
