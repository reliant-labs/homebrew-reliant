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
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.3/forge_darwin_arm64.tar.gz"
      sha256 "e9cfd464b0f6b4781834609345326f07c99c543fc5e3005169bdbc332e368038"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.3/forge_darwin_amd64.tar.gz"
      sha256 "6c5872c49a6f923c0e37fb34e87c8c771d7ddd26990f0bc195b5393361b9645a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.3/forge_linux_arm64.tar.gz"
      sha256 "919e314e0d1e91c9a698c21b8ce34a81c7e8e36a55a2ab39ad06ce3a44946a53"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.3/forge_linux_amd64.tar.gz"
      sha256 "cab13dd9276da2f1e717974e274dacce0f723d9529bb866126f1c56bdcd7cf26"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
