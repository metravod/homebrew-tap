class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.0/zori-v0.8.0-aarch64-apple-darwin.tar.gz"
      sha256 "91bc179fbab5f2364cce1f2016608478b081276f865dd757453c18770cba6aca"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.0/zori-v0.8.0-x86_64-apple-darwin.tar.gz"
      sha256 "98d42d64ab6e6d4f5da5337316dda47783f0d616b1fd4cc895a260a267d29aca"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.0/zori-v0.8.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "536e0ae6cc1c3134d70e36bbcd90b0bfc8a2426da5e31f2eff9f64634d2e9f5b"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.0/zori-v0.8.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "fb02d2f918de9290aa85070dd3fc24536818f9063231325c31a9afab83165abc"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
