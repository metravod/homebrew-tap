class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.2/zori-v0.6.2-aarch64-apple-darwin.tar.gz"
      sha256 "dd8ae586d0da6371b030a7f4ed5ce52278bbbd08cbcee61c5c715ecef4033315"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.2/zori-v0.6.2-x86_64-apple-darwin.tar.gz"
      sha256 "a549940d08c77ad8edf8dc5ef1fcb2a3efe6d06f26086e52dc7bb0068c153f7c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.2/zori-v0.6.2-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9592a7c2c199f5555b187855cdc560eb90ec77c830f3956e2352fdb2305b9f3a"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.2/zori-v0.6.2-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b113e047bc6b60d58fa1bb04e6f13a3d93c00055a579afcf7824bc0ed3fccf29"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
