class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  version "0.4.5"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.5/zori-v0.4.5-aarch64-apple-darwin.tar.gz"
      sha256 "9ddf74eb0518e190591ee1303d94ce1139ca4ac92965dfbf142e35096620dbc3"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.5/zori-v0.4.5-x86_64-apple-darwin.tar.gz"
      sha256 "2bafd2e1349f20dbbfbf2acd61aebb8b0d92aedf018eaebe85a5e79b7e999f10"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.4.5/zori-v0.4.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "cd5ca7d3181278e383e3647e2e2d103ab365575ce82c4bfecbe321ddb52973d6"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.4.5/zori-v0.4.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "3746a258303aca73a5175fe5b03c53c7f3c648bd191ba611577433015d823c02"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
