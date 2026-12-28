class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.7/zori-v0.8.7-aarch64-apple-darwin.tar.gz"
      sha256 "2f1f8555ac0b4ff712759bdcdb5dd1e2d1c6545f5da8a35ca4a47c9c33fb512e"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.7/zori-v0.8.7-x86_64-apple-darwin.tar.gz"
      sha256 "8132a380db81c3c327dbc914fd3fce849d90bc121b26ab8f881758e89025d76f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.7/zori-v0.8.7-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "b1ca2165f2c29d01f84c1a3fd624b230b55b25b815d6cbe86f28af4fbef5f6ed"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.7/zori-v0.8.7-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b34602b574e9db723ce2d7bf6769bda2e00d1fae263f7598e54080fe9d5be322"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
