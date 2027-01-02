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
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.30.0/rom-converto-cli-macos-arm64"
      sha256 "2b6c54b9514c0c082aabb1241a8122fdbff430d9da3ad77e525a7e8b616f5f38"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.30.0/rom-converto-cli-macos-x64"
      sha256 "89e160ba10f3287e9b0d47896e21398a0c0f5ff9ef9b4ef882e9cf7bc1a7b2a1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.30.0/rom-converto-cli-linux-arm64-musl"
      sha256 "040bea7a46dca30e2ba7898521731dd5f1f60a4d59f99223d4b7c0a2f23a9aaf"
    end
    on_intel do
      url "https://github.com/DevYukine/rom-converto/releases/download/v0.30.0/rom-converto-cli-linux-x64-musl"
      sha256 "c852ff398a407f028f00e48ac13672ec2b4fadef428e5c63555500338c656d3f"
    end
  end

  def install
    bin.install Dir["rom-converto-cli-*"].fetch(0) => "rom-converto"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rom-converto --version")
  end
end
