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
      url "https://github.com/reliant-labs/forge/releases/download/v1.59.0/forge_darwin_arm64.tar.gz"
      sha256 "450d23b79d0ee405238cc338b851bace0a45093254f9b9e326f21f52a03fc038"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.59.0/forge_darwin_amd64.tar.gz"
      sha256 "c657319981d777473c515dd07b0e6fcd84523966f94659380e1aded71f9949b5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.59.0/forge_linux_arm64.tar.gz"
      sha256 "d36d3d5d2c72a46812dfa1ac83b83238e5084951f72292dc3d8215519555adf5"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.59.0/forge_linux_amd64.tar.gz"
      sha256 "66a2ed0682ae20538fc8cbec9ebf2f54d6de76ae33dbcee9071dd31a35355826"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
