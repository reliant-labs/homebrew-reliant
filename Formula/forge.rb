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
      url "https://github.com/reliant-labs/forge/releases/download/v1.17.0/forge_darwin_arm64.tar.gz"
      sha256 "bdbef3af66ea306fde4b1a2c04488d7cc3016440c4dd489e4c7e8d5ea5831a08"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.17.0/forge_darwin_amd64.tar.gz"
      sha256 "685232deca26a8cba6dfb6c5db21a6ebaead132b0204471ab66e4f478afa1665"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.17.0/forge_linux_arm64.tar.gz"
      sha256 "51f78200593b575c57e264ef9ad0e9b065cdfc3fd2a15519eebfd1fb1f9be7ee"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.17.0/forge_linux_amd64.tar.gz"
      sha256 "fcce284ecc7e3f0df948db2739aa923a454d5f08a70a82c4658fb63a175e26e1"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
