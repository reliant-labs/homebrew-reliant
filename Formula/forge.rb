class Forge < Formula
  desc "Production-ready Go + Connect RPC + Postgres + Next.js project framework"
  homepage "https://github.com/reliant-labs/forge"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  on_macos do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.16/forge_darwin_arm64.tar.gz"
      sha256 "def20cc409e73de768be01bc2dac8a414a4ee1f7981b5826757e509f23957869"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.16/forge_darwin_amd64.tar.gz"
      sha256 "2150afd0528a878db78c596f5e7acf197f0c2e025fe2886351fd0eee652d7f56"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.16/forge_linux_arm64.tar.gz"
      sha256 "f3d3291c87d588cb4ff38878a51f3e68c50ae72b5447735f8fd5c193e399ef14"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.16/forge_linux_amd64.tar.gz"
      sha256 "0da74bc35a676b4e4f06811d16fec15c41f740b1c90196ada1c238a24bd788a0"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
