class Kupu < Formula
  desc "Markdown editor with a chat sidecar backed by a local CLI agent"
  homepage "https://github.com/metravod/kupu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.1.0/kupu-v0.1.0-aarch64-apple-darwin.tar.gz"
      sha256 "138b2d395decc0e5bf842ff5a38721aa4765d58de155b25074cb719440d87bd9"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.1.0/kupu-v0.1.0-x86_64-apple-darwin.tar.gz"
      sha256 "ed95f8770bf56b6c0f74c1834639fc0cece34504698cb6ff0658ca6707ff3716"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.1.0/kupu-v0.1.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "d34375f839ab8e235efc72fdebc4dcd73a8b654f541a2d95e2838efa480d1939"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.1.0/kupu-v0.1.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "8f67f97a3cb60415f704fa0d4cd15c5b68bea40ffd892909275e0dd217fd1f11"
    end
  end

  def install
    bin.install "kupu"
  end

  test do
    assert_equal "kupu #{version}", shell_output("#{bin}/kupu --version").strip
  end
end
