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
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.2/forge_darwin_arm64.tar.gz"
      sha256 "66c589df1fdd3f301432db9bc8b3c6db7942cf97ed3dbdfab555de26679b1289"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.2/forge_darwin_amd64.tar.gz"
      sha256 "42ba8fd0a6c24f6c763caead4ab015cf3b32194a43205517ec53f930164bbfe3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.2/forge_linux_arm64.tar.gz"
      sha256 "4973fa109c28ea62de193657516fd6d771d1ed63aafd55a6019606752435249e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.2/forge_linux_amd64.tar.gz"
      sha256 "d0d8a66ccafab728bb1801bff5710371b4be43fbdcb1098e8dadea019ee86c3d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
