class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.1/zori-v0.8.1-aarch64-apple-darwin.tar.gz"
      sha256 "62473506e9e114828a8aca7be190ed930f22c441f566765219ac2ad04791b117"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.1/zori-v0.8.1-x86_64-apple-darwin.tar.gz"
      sha256 "28ed388fbab9e1391a2f8187275ce62ed4f08da3b34cfd6994aa98fc23d84281"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.1/zori-v0.8.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "c42e9d49c319fe8ab900841355a77a5b6d0701e8b29413f08b0cd1838ede2eaf"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.1/zori-v0.8.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4e5b0722e670bf628fb88c8861ee5a37630b01feacfd0e3c72bd61ab1aa80516"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
