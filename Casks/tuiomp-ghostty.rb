cask "tuiomp-ghostty" do
  version "0.2.3"

  on_arm do
    sha256 "34f68466634e1b8bfaa4a34fff54668e27d69b3bb4906483ddf619ca9f658093"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp-ghostty_0.2.3_Darwin_arm64.tar.gz"
  end
  on_intel do
    sha256 "e9feaac4a1a818c6972ed4aeb32eb37e1cc3db0d54a45fe0b29ff05016c3a895"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.3/tuiomp-ghostty_0.2.3_Darwin_x86_64.tar.gz"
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
