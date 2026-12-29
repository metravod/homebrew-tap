class Kupu < Formula
  desc "Markdown editor with a chat sidecar backed by a local CLI agent"
  homepage "https://github.com/metravod/kupu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.3.0/kupu-v0.3.0-aarch64-apple-darwin.tar.gz"
      sha256 "221823487409e123b716d84317f099a1ba51e42fe3c1ffcb66d7bf009107bac0"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.3.0/kupu-v0.3.0-x86_64-apple-darwin.tar.gz"
      sha256 "a029fc224affc286f28b6794383af725d07baa02247ecaa3ede81ee0e5a142b3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.3.0/kupu-v0.3.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "106381d0ae49562fbf0361167906a115ae350fc5d8f129a07cd6ad2cabdae82e"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.3.0/kupu-v0.3.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "62634e66cebece9faf27033fd499819b139ca88da165da6aeb0215efa2c2d8df"
    end
  end

  def install
    bin.install "kupu"
  end

  test do
    assert_equal "kupu #{version}", shell_output("#{bin}/kupu --version").strip
  end
end
