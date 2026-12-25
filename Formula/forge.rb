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
      url "https://github.com/reliant-labs/forge/releases/download/v1.55.0/forge_darwin_arm64.tar.gz"
      sha256 "ebffce7adb3341e2da298c1f8f70c7a30dc1f5c72953156ce046b4bc8b3a146a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.55.0/forge_darwin_amd64.tar.gz"
      sha256 "7d6c6340ad509e6abcdd0c4e7b2b5c1425b54b20873d4d20c4f3599b4d8c5213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.55.0/forge_linux_arm64.tar.gz"
      sha256 "7b56022f0df98b5508025b21e00a46540bc4439f65fcc7c3f1818285eabdd1cb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.55.0/forge_linux_amd64.tar.gz"
      sha256 "6a85a1d433d1624714dbd967be697487cde339688da05694565a9788cc069902"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
