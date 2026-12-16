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
      url "https://github.com/reliant-labs/forge/releases/download/v1.35.0/forge_darwin_arm64.tar.gz"
      sha256 "bf09fb12a2d75dc3329f8ce913c4ec72c57837e10a3cd73938ac999a5f5e329e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.35.0/forge_darwin_amd64.tar.gz"
      sha256 "675d43e553fad29a727407eb5191c386459098f70a5b4f2fe449eefd65da3afb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.35.0/forge_linux_arm64.tar.gz"
      sha256 "6e18e310a59990debf48b25b301af9f151fcb3cc2123a09f7876b61f4a4f826c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.35.0/forge_linux_amd64.tar.gz"
      sha256 "449b703f769376fd8e5480a352572b2b3fb5669bab6091e312085a3a50fc4b1e"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
