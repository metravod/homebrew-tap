class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.5/zori-v0.8.5-aarch64-apple-darwin.tar.gz"
      sha256 "34fca92129b69b46f040e65c055ca0fefcf559b7a897bf783e64465b75998e17"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.5/zori-v0.8.5-x86_64-apple-darwin.tar.gz"
      sha256 "d06fa87a7dad056593b40fe29b02cc0c03f2db65c0476dcaabf5189e7c43d830"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.5/zori-v0.8.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "e32282c9fdb14218cf14dd9a2a915f8a61b2b8feb38f2f8413ca71398eec2f33"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.5/zori-v0.8.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "b3f9d122e020a4ad8aad087a570eb2778b8538566b63063f5ca839035eeffab8"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
