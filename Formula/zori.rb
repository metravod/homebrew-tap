class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.10/zori-v0.8.10-aarch64-apple-darwin.tar.gz"
      sha256 "cb03d2849f5a16d8fa33a72bf05f6d7ba54fe45ba272e24f15fc4e853020e266"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.10/zori-v0.8.10-x86_64-apple-darwin.tar.gz"
      sha256 "905c92f85ad3967dd5429ead269f1d4f86e59bc98614dfa33e8e716e6d4259be"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.10/zori-v0.8.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "508c144d3e530b837c47ac11917ec215c5fdbd33dec231d35f3df4a2f16538e1"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.10/zori-v0.8.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "def2018fac5a9f7357f25c1a4908226d88957cbee3e67ee54da0740c5bf106a4"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
