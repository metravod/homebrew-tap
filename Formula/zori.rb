class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  version "0.4.6"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.6/zori-v0.4.6-aarch64-apple-darwin.tar.gz"
      sha256 "834ef5962764955a58a2c9caa46c51ff94b7d9a9d2f247e2409a49b2df3ad1ca"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.6/zori-v0.4.6-x86_64-apple-darwin.tar.gz"
      sha256 "c436e2115edb5cdecbe2f27248f49cd06e0a80f8e4670878543322a8d4aec353"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.6/zori-v0.4.6-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e03963bfa6cf7d91309ce82b719acd224036c146960004ab9204f5cc1d88045e"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.6/zori-v0.4.6-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0f6e0366431439aceb9d555b58ed10aa180f4ce36fc66bd849a79f08e362ab17"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
