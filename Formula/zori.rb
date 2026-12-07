class Zori < Formula
  desc "Run local CLI coding agents in parallel with YAML flows"
  homepage "https://github.com/metravod/zori"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.5/zori-v0.5.5-aarch64-apple-darwin.tar.gz"
      sha256 "a3dd70e4faf4bacfc7dcf3016f86bcf45b2b8e08a7607cbcfc52c20a28a90dd7"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.5/zori-v0.5.5-x86_64-apple-darwin.tar.gz"
      sha256 "88c86d749609adcb6644c894f9c7c931dd76fc8fc4a56ba10fb121a9323f6e18"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/metravod/zori/releases/download/v0.5.5/zori-v0.5.5-aarch64-unknown-linux-gnu.tar.gz"
      sha256 "9b7f8e5cd2a3d95c7f7abb9e3210bb7eb9ce94db77f09869461a1aabe5bcc560"
    end
    on_intel do
      url "https://github.com/metravod/zori/releases/download/v0.5.5/zori-v0.5.5-x86_64-unknown-linux-gnu.tar.gz"
      sha256 "4701bfa3de91d8a5426179fcab9389fc504aec8a8303a19cb843020536a8be60"
    end
  end

  def install
    bin.install "zori"
  end

  test do
    assert_equal "zori #{version}", shell_output("#{bin}/zori --version").strip
  end
end
