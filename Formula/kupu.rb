class Kupu < Formula
  desc "Markdown editor with a chat sidecar backed by a local CLI agent"
  homepage "https://github.com/metravod/kupu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.2.1/kupu-v0.2.1-aarch64-apple-darwin.tar.gz"
      sha256 "bdb3ac8a08d480ddb58c039c2a5da3ea05959c572ac86f1dc1833d1bb74a863a"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.2.1/kupu-v0.2.1-x86_64-apple-darwin.tar.gz"
      sha256 "34c889d143cbd1fab1f6759ba856e818096844b273f2e93a0afdcf20d496489b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.2.1/kupu-v0.2.1-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "dedbfb30cfbed03fa986fed1882b8c1da4c64b90eb198d0ccbe771a649547019"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.2.1/kupu-v0.2.1-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "0d4edd3f59c924d52e545a422c175269abcfe0022f4cb5c5cf5565d6ca9dba86"
    end
  end

  def install
    bin.install "kupu"
  end

  test do
    assert_equal "kupu #{version}", shell_output("#{bin}/kupu --version").strip
  end
end
