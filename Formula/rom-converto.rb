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
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.29.0/rom-converto-cli-macos-arm64"
      sha256 "e78505badb79da3f4ea29d84576d74e0aeb18632436621a0bb1086fc68120247"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.29.0/rom-converto-cli-macos-x64"
      sha256 "e80c1075532615afee29e58ebb6fe4a25959b43b65fdd63305966d750aa590d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.29.0/rom-converto-cli-linux-arm64-musl"
      sha256 "56ba7b5a2e13a4692c6b5a407c2cd537fe59e8a18d1e2c0c4a16ed45ee71254a"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.29.0/rom-converto-cli-linux-x64-musl"
      sha256 "02d7f7be2c1a9369ff2116f8a4c98ee23754ca55be5d9bd4cba656bf6b518f2a"
    end
  end

  def install
    bin.install Dir["rom-converto-cli-*"].fetch(0) => "rom-converto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rom-converto --version")
  end
end
