class RomConverto < Formula
  desc "Convert, compress, verify and inspect ROMs and disc images"
  homepage "https://github.com/DevYukine/rom-converto"
  license "MIT"

  livecheck do
    url :homepage
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.28.0/rom-converto-cli-macos-arm64"
      sha256 "9638b25d5fde149f6ae1b50a3445e0d6c74b49c7b7418c515cb5ccc609d2dd5a"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.28.0/rom-converto-cli-macos-x64"
      sha256 "f451f42cf2b9e55c36105c66a1ec25033331d08846cbc108429898da72d181c5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.28.0/rom-converto-cli-linux-arm64-musl"
      sha256 "5c98c8dfcea668977542e75bf767027a84935c01565826178a5d464a0a4b05e6"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.28.0/rom-converto-cli-linux-x64-musl"
      sha256 "3330a61c39ae2b0018cce95f466b136096c23fbe7806a5747c08e80c537c511d"
    end
  end

  def install
    bin.install Dir["rom-converto-cli-*"].fetch(0) => "rom-converto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rom-converto --version")
  end
end
