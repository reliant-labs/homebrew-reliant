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
      url "https://github.com/reliant-labs/forge/releases/download/v1.70.0/forge_darwin_arm64.tar.gz"
      sha256 "075dcf5d2f9d3057db73fec9bc68c41272c48c30747580ffb94529a72f854ba0"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.70.0/forge_darwin_amd64.tar.gz"
      sha256 "37fa160e41d135744ab9a67fd8d235c6b7dff6ab9f2214f56e2d61cc1f61aebd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.70.0/forge_linux_arm64.tar.gz"
      sha256 "ae2708a21bf698ba7e0936b99d44fbd3476c192eefa44c5d8774fc91406eac35"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.70.0/forge_linux_amd64.tar.gz"
      sha256 "7c8a179a1482ec453acc7e73d8409a2ed23f5455a53caa5525dfc6c6d04be562"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
