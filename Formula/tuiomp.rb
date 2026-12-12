class Tuiomp < Formula
  desc "Terminal window manager (fork of tuios) trimmed to host oh-my-pi"
  homepage "https://github.com/emretuna/tuiomp"
  version "0.1.0"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp_0.1.0_Darwin_arm64.tar.gz"
      sha256 "60c095826d3ab9dae24595f6ca904a432fd09b0f8426be424dc85457e7f49691"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp_0.1.0_Darwin_x86_64.tar.gz"
      sha256 "f072941acb1c0988e2dd89cab79980bae4984fda49a330fa2158a80fd0d60e5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp_0.1.0_Linux_arm64.tar.gz"
      sha256 "d68f46ee53cc6cf1e7b62faa70d4b8282d649b56d45ffd031de80efcab02737e"
    end
    on_intel do
      url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp_0.1.0_Linux_x86_64.tar.gz"
      sha256 "2555029e24e0042ebeb30d122337da7c7312805a2ed94de1786978ca6687403d"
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
