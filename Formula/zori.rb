class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.9/zori-v0.8.9-aarch64-apple-darwin.tar.gz"
      sha256 "8b3f625b2654b478bd979739050fec8ec145f930ea7f18984cb5ad6f7325a477"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.9/zori-v0.8.9-x86_64-apple-darwin.tar.gz"
      sha256 "fa422e6c04cfc96952fe2af7a87761de67670745f0a0db02c5fe3ceab59be71d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.9/zori-v0.8.9-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c3ec5496d422eac780d4deea5037b0d1ec37daac1a6e5dfeead3316ad5f82d5a"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.9/zori-v0.8.9-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "39f33c6188f8c2cd77a39d1ed8328072b5787833b5af375e7e1b81751a1edb50"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
