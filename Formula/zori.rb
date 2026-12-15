class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.1/zori-v0.7.1-aarch64-apple-darwin.tar.gz"
      sha256 "90359c611b9921f2ec8cc5645b0a93e73a8ec4ae3839de5d284f9bb1f2c2d0c1"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.1/zori-v0.7.1-x86_64-apple-darwin.tar.gz"
      sha256 "02105a1433fa53d087a898ae756859453d5b728892ddac7ceb7af1f762bab58d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.7.1/zori-v0.7.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "08fa85f1c34156c0db916175d8ae651ef4260a3d4810bedcd4d14cd024029aae"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.7.1/zori-v0.7.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "c58897bf8ea51ee6da0a57e7bd092c53fbbd300a24fbca333709a1d6900e1cd0"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
