class Kupu < Formula
  desc "Markdown editor with a chat sidecar backed by a local CLI agent"
  homepage "https://github.com/metravod/kupu"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.4.0/kupu-v0.4.0-aarch64-apple-darwin.tar.gz"
      sha256 "cac1ba72ed4b4c8b258b38f489e85c23c4fc0397daf822e9884e2f2f6f5dd137"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.4.0/kupu-v0.4.0-x86_64-apple-darwin.tar.gz"
      sha256 "09f2375f57be8669c9e7968bcbb3265482e20f0cd2872efb292ba3bb28483023"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/kupu/releases/download/v0.4.0/kupu-v0.4.0-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "3246cc98fc8aa00b37b6ec4096e44b086d5c1dea10e7e5015d09e84a0f5e562b"
    end
    on_intel do
      url "https://github.com/metravod/kupu/releases/download/v0.4.0/kupu-v0.4.0-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "ce10b797e17a4079fd879802533ccc36ede972f4cd9c940535e1c955da0288c5"
    end
  end

  def install
    bin.install "kupu"
  end

  test do
    assert_equal "kupu #{version}", shell_output("#{bin}/kupu --version").strip
  end
end
