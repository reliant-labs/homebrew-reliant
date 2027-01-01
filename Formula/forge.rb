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
      url "https://github.com/reliant-labs/forge/releases/download/v1.71.0/forge_darwin_arm64.tar.gz"
      sha256 "2ff739318106028e33ed3865bdffb6d3ef0ec5ee77439bebf74cef739621d5f8"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.71.0/forge_darwin_amd64.tar.gz"
      sha256 "1f96bcab8a1ff43ee987888b8cf5ca7f05311140e98acc386a610afc084cd6e5"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.71.0/forge_linux_arm64.tar.gz"
      sha256 "22bc6515a67581f36beadf9e6271147871140998d7405409784a75ed2b523c7e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.71.0/forge_linux_amd64.tar.gz"
      sha256 "f35dd7e4526b4a2e6b658fb4366deda2a3a6f8881c7698e7c59cffc565b6105e"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
