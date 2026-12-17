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
      url "https://github.com/reliant-labs/forge/releases/download/v1.37.0/forge_darwin_arm64.tar.gz"
      sha256 "c7c3afbdcd9bc4cacc46f49dc2f4d7442cb1cd7e8f266991ca3dce3594b2c42c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.37.0/forge_darwin_amd64.tar.gz"
      sha256 "3e272a7a960405d439843cdf10f4f4f293e9d39d0284a0971148a801d9ffa66f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.37.0/forge_linux_arm64.tar.gz"
      sha256 "758673b289340c301c222c1cc0367138a1549d93cfff4189634920207267e5e1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.37.0/forge_linux_amd64.tar.gz"
      sha256 "763fbcfdd692627df433d3b376062832e4d23b3550c7632745049c26f9487a71"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
