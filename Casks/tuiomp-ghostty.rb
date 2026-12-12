cask "tuiomp-ghostty" do
  version "0.2.1"

  on_arm do
    sha256 "1db6fab44f780bc1fe7c28dc18c9bb414f1ba0552a385d12208313ab4eb75c03"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp-ghostty_0.2.1_Darwin_arm64.tar.gz"
  end
  on_intel do
    sha256 "a92007693b3a79d5694a648227478b4ea3f1903d333a41c56d2ff071f61196aa"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.1/tuiomp-ghostty_0.2.1_Darwin_x86_64.tar.gz"
  end

  name "tuiomp-ghostty"
  desc "tuiomp built with the libghostty-vt terminal engine"
  homepage "https://github.com/emretuna/tuiomp"

  binary "tuiomp"

  postflight do
    system_command "/usr/bin/xattr", args: ["-dr", "com.apple.quarantine", "#{staged_path}/tuiomp"]
  end

  caveats <<~EOS
    tuiomp-ghostty installs a binary named tuiomp, the same name the
    tuiomp formula links. Uninstall the formula first:
      brew uninstall tuiomp
    On Linux, take the tuiomp-ghostty archive from the release page
    or build with scripts/install.sh ghostty.
  EOS
end
