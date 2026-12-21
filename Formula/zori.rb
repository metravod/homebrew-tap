class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.10/zori-v0.7.10-aarch64-apple-darwin.tar.gz"
      sha256 "62648e43dd3641fe7d427cd944384714df0258592ce257fecd999c032a4b9653"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.10/zori-v0.7.10-x86_64-apple-darwin.tar.gz"
      sha256 "504c064442343f974bdf086ae6853e32a9a2259138d566670ae3215f717b32eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.10/zori-v0.7.10-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "065c175ba478a8b2173b4acdd64ca6c50bc8039161e51190f4a57a403c5b9a05"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.10/zori-v0.7.10-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "f6cf41ccd981c555b5cf585b27bba7c91128491e955b702025a61aa2e175ac86"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
