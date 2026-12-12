class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.3/zori-v0.6.3-aarch64-apple-darwin.tar.gz"
      sha256 "25a2be5e76cb663b8a92bd579cd52bccf455f9677b41d240386593d78448af45"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.3/zori-v0.6.3-x86_64-apple-darwin.tar.gz"
      sha256 "927ca980686892e0f3f5ed77815522643b4027c5c5162a61a94552ce781ec717"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.6.3/zori-v0.6.3-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "4068d61dac4dbcfe4bbcabae793237336d7d375dc16814cbf539b1b78986ea69"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.6.3/zori-v0.6.3-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0de62f2d4b6a3704cbe06a1d0c5a027cb8fed825d570648d827484c6c238a414"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
