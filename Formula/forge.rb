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
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.1/forge_darwin_arm64.tar.gz"
      sha256 "1049e4d2e820ffacfe38b1a90381b65d6a59da672be25f2e0f884b53bb62af54"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.1/forge_darwin_amd64.tar.gz"
      sha256 "41fb894a682126e1813ee80127a6f9d575a3296f8866bd2954fadea57f86cfc4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.1/forge_linux_arm64.tar.gz"
      sha256 "58529f0ba38f0709f5d1b0d79790a6876fc056ca95328c778d2249c9995fcb11"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.72.1/forge_linux_amd64.tar.gz"
      sha256 "a4b6f8617467dd8b84c41697c2f4581c56808e9a3dfbd38a95e86a30a811363a"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
