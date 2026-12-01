class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  version "0.4.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.4/zori-v0.4.4-aarch64-apple-darwin.tar.gz"
      sha256 "fd0e4e49029ee6e42803b9daa00df6b8c87be643cc64c6fddd5cf8d5a251728a"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.4/zori-v0.4.4-x86_64-apple-darwin.tar.gz"
      sha256 "0bbe7646acc9462c37198ca8cbd43c7d047f12ae257504c1fb15deb768d6d6a7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.4/zori-v0.4.4-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c098938e6ade60755845cf8117f7f025cea38d1d443aaeb7bcd6b0fb4a9b2052"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.4/zori-v0.4.4-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "85dbe944df30530e0ce3423794dd2802ccb83779d695eede08ab019eda33926f"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
