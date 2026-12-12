class Tuiomp < Formula
  desc "Terminal window manager (fork of upstream tuios) trimmed to host oh-my-pi"
  homepage "https://github.com/emretuna/tuiomp"
  version "0.2.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp_0.2.0_Darwin_arm64.tar.gz"
      sha256 "d4d1a1f34318edd9203d88cc40baf8c69837b32c722c84f4bd804b9a3a5f6988"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp_0.2.0_Darwin_x86_64.tar.gz"
      sha256 "21452e86c70a99a0de69d4c3415bfa0dec4a56b9bcd68e77c2bfcd4e071a1406"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp_0.2.0_Linux_arm64.tar.gz"
      sha256 "6afcf7218e807b86553e9820fe9360411906022836c25e30e902ff7b348819a1"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp_0.2.0_Linux_x86_64.tar.gz"
      sha256 "bd30d9d8f5ae9be9cae47455af5e0e5a9933beea08f14983facb41c9aad919de"
    end
  end

  def install
    bin.install "tuiomp"
  end

  def caveats
    <<~EOS
      The tuiomp binary is not signed. If macOS blocks it on first run,
      remove the quarantine attribute:
        xattr -dr com.apple.quarantine #{bin}/tuiomp
    EOS
  end
end
