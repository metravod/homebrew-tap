class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.8/zori-v0.8.8-aarch64-apple-darwin.tar.gz"
      sha256 "5eca769be6d14fd60b2de3a3290c5911342c650fb86268fb328ca8e2ef599ca4"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.8/zori-v0.8.8-x86_64-apple-darwin.tar.gz"
      sha256 "b32ae82c9bdc8517a792bd1e1a8fb441c961c8c4b092725b6a1b00a1983873b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.8.8/zori-v0.8.8-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "328ad3247dd70b770c3aca94bc62c97d9afb9c7a108305851944921639e2f5a7"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.8.8/zori-v0.8.8-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "1633306b1c0133a5309f58032a1df93bd2b3d8c7008dc0e5eafd4166d87c5cae"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
