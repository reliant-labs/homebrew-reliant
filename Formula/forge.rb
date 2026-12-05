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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.13/forge_darwin_arm64.tar.gz"
      sha256 "a8a8ed5155ad4982706247f6be35dafa389d918f147aeaa21a0fbc84ac17db2e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.13/forge_darwin_amd64.tar.gz"
      sha256 "726084420771e51c1d237264123bb831ad2543fba32e96ed27739f5dd2889316"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.13/forge_linux_arm64.tar.gz"
      sha256 "da9cb3bce7261c529ede30dc1b84c7bbbef4f790b0c4d877a39d22c18137c9c0"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.13/forge_linux_amd64.tar.gz"
      sha256 "0008cbd3393bc975686cb1ab0790ba6541353a6d3cc5c5c7fe77412458c0ee16"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
