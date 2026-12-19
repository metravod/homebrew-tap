class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.6/zori-v0.7.6-aarch64-apple-darwin.tar.gz"
      sha256 "cd53569877b3a0592c2e17c98f4b2303b7f46e3039c56aeb3e447ef5c4ac5c8c"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.6/zori-v0.7.6-x86_64-apple-darwin.tar.gz"
      sha256 "96dc1f38ac2ac6ef1e2eb9af4741106367c90fe738b54d4a912967092bf92481"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.6/zori-v0.7.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e363938427d216131a67e03f2b2f8ee83a2f54596b8b00e2c02a6c10801b94b8"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.6/zori-v0.7.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "bb34afde021b235cd12c75693de70b9d31e73b0a695b51f814e90d16aa0d4fe8"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
