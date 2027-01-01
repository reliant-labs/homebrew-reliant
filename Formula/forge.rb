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
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.0/forge_darwin_arm64.tar.gz"
      sha256 "7f47f1eb9deff10bac8f4d466e9fa4446f7a3e041fb80445f21ae9d0eb40dab1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.0/forge_darwin_amd64.tar.gz"
      sha256 "fa39bb5f35bf6ac398575e4e0cc53e012d62e777f89cca1b329c2d5b304d1280"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.0/forge_linux_arm64.tar.gz"
      sha256 "ffff0bbe413e17be366810eae839db56fb55f26ab772fc975bddb5dd2797b48d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.0/forge_linux_amd64.tar.gz"
      sha256 "5b4d76770dc275f28e23e86af01f263d99f90298712248b9ec79de81dcfadb07"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
