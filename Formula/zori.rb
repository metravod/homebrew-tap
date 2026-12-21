class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.12/zori-v0.7.12-aarch64-apple-darwin.tar.gz"
      sha256 "02aacf7bdbe5de1cd27ea8d93af677de0e30bab38dae25ffeeec5d0a76c1a31e"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.12/zori-v0.7.12-x86_64-apple-darwin.tar.gz"
      sha256 "4e56319fca2b9f0a2a41d3c68526c7abd9ba0bdbcf2fb3ae5beee9223de481b9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.12/zori-v0.7.12-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "43cc1f13cdc7d451d7cb25571ea4a53e04b412518284d70342a888c22c3ac456"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.12/zori-v0.7.12-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0164d88ef6bbf7498870100018ebddcfbf11bed3be6a658a4395d95d82bc5a1b"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
