class Tuiomp < Formula
  desc "Terminal window manager (fork of upstream tuios) trimmed to host oh-my-pi"
  homepage "https://github.com/emretuna/tuiomp"
  version "0.2.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp_0.2.3_Darwin_arm64.tar.gz"
      sha256 "93af3c6cce75f6a6108a97fe38332e2f2e0f7a5ff7ac959fb0afb4108ed4e4c7"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp_0.2.3_Darwin_x86_64.tar.gz"
      sha256 "1c1b7495dc242b50ae601c675621c1e51acd4a9c3bb57001676adf1b81f388ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp_0.2.3_Linux_arm64.tar.gz"
      sha256 "fef06301d90f50d5b15fb73d5e00a4c228bd199a7df2ccddf43a9d994f79807e"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp_0.2.3_Linux_x86_64.tar.gz"
      sha256 "7c824859a192c1734f6e6fe064313cf3cce986f71a820665843f031f236b3b82"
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
