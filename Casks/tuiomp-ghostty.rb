cask "tuiomp-ghostty" do
  version "0.2.0"

  on_arm do
    sha256 "42988b25b35b1fcdb07c946c0a3b07e9c30d7e9b03951897d4dbb6da2e91a0df"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp-ghostty_0.2.0_Darwin_arm64.tar.gz"
  end
  on_intel do
    sha256 "9a4b82750c8193c713e9e9707cd66a589ba139ce13e718ba71a73bb7c56c835f"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.2.0/tuiomp-ghostty_0.2.0_Darwin_x86_64.tar.gz"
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
