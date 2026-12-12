class Tuiomp < Formula
  desc "Terminal window manager (fork of upstream tuios) trimmed to host oh-my-pi"
  homepage "https://github.com/emretuna/tuiomp"
  version "0.2.1"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp_0.2.1_Darwin_arm64.tar.gz"
      sha256 "371765b9cee8b2e2cefd35b4183fa93760c8015401e3b5162fd90d11a0c55d5a"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp_0.2.1_Darwin_x86_64.tar.gz"
      sha256 "367b58c7cd13e25f931e7cc96544e0c5f536904b7d8270bd1f8b5a484e69cb2d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp_0.2.1_Linux_arm64.tar.gz"
      sha256 "25c5db389f12341bc39542400c06498a995b082582bdaadadcd7e2c3e7a90bf6"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp_0.2.1_Linux_x86_64.tar.gz"
      sha256 "06369c9d3375b42c8c50bfba21c2f0642446d632d30a33be7819f2b87b38dbd0"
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
