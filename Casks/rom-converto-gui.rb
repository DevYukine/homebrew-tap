cask "rom-converto-gui" do
  arch arm: "arm64", intel: "x64"

  version "0.30.0"
  sha256 arm:   "0cedb6a907346773ffd693824c68d2ddae1812f8af4df27054fabd292919714d",
         intel: "dca554fe962ecb9eda4003a6ee704edb159614b50f193ed9e36d215718dd884f"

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
