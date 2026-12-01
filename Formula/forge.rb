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
      url "https://github.com/reliant-labs/forge/releases/download/v1.16.0/forge_darwin_arm64.tar.gz"
      sha256 "20730514d3fb540e37e4a8efc07b610e5248655e87c1677fe15a588e8376dedf"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.16.0/forge_darwin_amd64.tar.gz"
      sha256 "201d538f9a8e60bf766e57a221130ca803edd751cdcf60a79aa229e0a5dd0ad0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.16.0/forge_linux_arm64.tar.gz"
      sha256 "96cfb445112c2b734a90854e4ebc13c119e93507b48e0cf22cdee6290a13f8ad"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.16.0/forge_linux_amd64.tar.gz"
      sha256 "b277ee313b61069a494a0821c495a99fb029ce20d0310a7349a0eff937153f91"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
