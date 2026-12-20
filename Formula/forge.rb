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
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.1/forge_darwin_arm64.tar.gz"
      sha256 "4ad073c60c5d56db968570663813762eb86a91ae5038c580240c8ee9881851fb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.1/forge_darwin_amd64.tar.gz"
      sha256 "56c126fecafba7f6e0cea973768671337083fac215d85f5595418abdf5e9ec64"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.1/forge_linux_arm64.tar.gz"
      sha256 "ddd318c6c67f92e94e691487dcc465b6b2f1e3c7e24c806b37a2638755ef9996"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.1/forge_linux_amd64.tar.gz"
      sha256 "5ffbaa38d628b7fe6b8cbde4720f31696fa9299ac6919de11702db961c03b902"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
