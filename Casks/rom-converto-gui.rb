cask "rom-converto-gui" do
  arch arm: "arm64", intel: "x64"

  version "0.28.0"
  sha256 arm:   "22bd4d6b59fc8316e4e4346dd48e252c0d540d9aa8925762eabd9278962d12e3",
         intel: "77d8d9aa7857496a6e809b719185a984a02330522fd8bebc0018c49a9e46d76d"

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
