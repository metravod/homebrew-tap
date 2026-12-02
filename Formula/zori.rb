class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  version "0.5.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.0/zori-v0.5.0-aarch64-apple-darwin.tar.gz"
      sha256 "7aa2acdfe94bf36f30575d4ea55c0bdc8f0cca94803804d85c10e63599eab3b8"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.0/zori-v0.5.0-x86_64-apple-darwin.tar.gz"
      sha256 "56d41383c6241fc82296a9cf5c6cd41ba20dc3b84a13af6660a95636cf43793f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.0/zori-v0.5.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9ec2fe5ac535bd0b6365d37f69bedaf178d3b953f5a7879f5cdca14f3b96a9c0"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.0/zori-v0.5.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "7974b7fb4c6c0510b443bed4ee12278b843a939f8165655d46471cb56af26843"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
