cask "rom-converto-gui" do
  arch arm: "arm64", intel: "x64"

  version "0.29.0"
  sha256 arm:   "4ebdb20760d89fb12ff6a330067fbf25629ca51d4314ba88b7bcd6222d21bbdc",
         intel: "32c9db1dd7635342c19682931dcc2bf67b5ae2f2b7d78ba4c4541ab116e22888"

  url "https://github.com/DevYukine/rom-converto/releases/download/v#{version}/rom-converto-gui-macos-#{arch}.dmg"
  name "rom-converto"
  desc "Convert, compress, verify and inspect ROMs and disc images"
  homepage "https://github.com/DevYukine/rom-converto"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  auto_updates true
  depends_on :macos

  app "rom-converto.app"

  zap trash: [
    "~/Library/Caches/com.devyukine.rom-converto",
    "~/Library/HTTPStorages/com.devyukine.rom-converto",
    "~/Library/Preferences/com.devyukine.rom-converto.plist",
    "~/Library/Saved Application State/com.devyukine.rom-converto.savedState",
    "~/Library/WebKit/com.devyukine.rom-converto",
  ]

  caveats <<~EOS
    rom-converto is ad-hoc signed and not notarized. On first launch, open
    System Settings > Privacy & Security and click Open Anyway.
  EOS
end
