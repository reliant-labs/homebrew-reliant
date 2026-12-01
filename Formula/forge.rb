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
      url "https://github.com/reliant-labs/forge/releases/download/v1.21.0/forge_darwin_arm64.tar.gz"
      sha256 "df15f4ea6bd19f8c29d47e4ef4c1d88155649643df658aef109db53f70f4a995"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.21.0/forge_darwin_amd64.tar.gz"
      sha256 "6c20a5b55df26acd2b2b08a3eb886790cf1f6c851c2b6ef8bc0475beb6d07f97"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.21.0/forge_linux_arm64.tar.gz"
      sha256 "ca0d107a97f4f0b4773578bc4ca8542ab0c476c26d66bed226d2b2d451f29ef1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.21.0/forge_linux_amd64.tar.gz"
      sha256 "cd5f83e81f5c7bf68c3ead62a8463d1a111dcdabcf6ff8bd4ee806c1f1461f47"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
