cask "tuiomp-ghostty" do
  version "0.1.0"

  on_arm do
    sha256 "c888cb5f6d4c21936e9af720c77427069fff4022e63a7eaeaf9df2186c7d2e2b"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp-ghostty_0.1.0_Darwin_arm64.tar.gz"
  end
  on_intel do
    sha256 "acabafb72abc5f1e88b7e065952c0f5d7da2d393eb4f5a125d5a58062b9e3dc5"
    url "https://github.com/emretuna/tuiomp/releases/download/v0.1.0/tuiomp-ghostty_0.1.0_Darwin_x86_64.tar.gz"
  end

  name "tuiomp-ghostty"
  desc "tuiomp built with the libghostty-vt terminal engine"
  homepage "https://github.com/emretuna/tuiomp"

  conflicts_with formula: "tuiomp"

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
