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
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.0/forge_darwin_arm64.tar.gz"
      sha256 "90b6d903024342f338a109366ae0ee1813c4489845345b66bb0b5864e6af4786"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.0/forge_darwin_amd64.tar.gz"
      sha256 "e2505fc13cb5a170f77ca116ef91f6ee416ab763a6ba4551417a9ebadb2e6dab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.0/forge_linux_arm64.tar.gz"
      sha256 "3e5ea0b0cb7634650ce7ab3e2931a361225659dd954c0834ab64c3d030f03b9f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.0/forge_linux_amd64.tar.gz"
      sha256 "2fd7370b3411f9cad2fc119ac5d7ad3189b9ce2caba83eba90984e73c60412ef"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
