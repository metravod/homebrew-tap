class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.5/zori-v0.7.5-aarch64-apple-darwin.tar.gz"
      sha256 "ad97f84104bb1d6f1bcd24f346f262f3e33973cdbabf26c5c850607f3abf1452"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.5/zori-v0.7.5-x86_64-apple-darwin.tar.gz"
      sha256 "9c33c5b02a6e74177bd57a0bab8c239f0949e446fd6ed1546551902040f2edfb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.5/zori-v0.7.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "a3ff1ca179a7cdb1fd6d83819f967e0597ef27ca7fc747d5e4735a9e076a4758"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.5/zori-v0.7.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "80edd69464e39994b3ee01d6c9c18e4a9cb89a1086803a2f20bc3a97b59a8b07"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
