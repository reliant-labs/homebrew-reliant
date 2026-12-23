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
      url "https://github.com/reliant-labs/forge/releases/download/v1.52.0/forge_darwin_arm64.tar.gz"
      sha256 "9af9e99c4afbaa65ab7d0524f749c60615185c3cc658788460b4230778eda478"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.52.0/forge_darwin_amd64.tar.gz"
      sha256 "4e4dfba664107b0c0ca777bbf7d4f235dd19b8d310a3c34c7c639dc083bd0964"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.52.0/forge_linux_arm64.tar.gz"
      sha256 "89de53ad40fb380f3ed700b87358cc56a01d146dbcfefd5064118136400753a1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.52.0/forge_linux_amd64.tar.gz"
      sha256 "d5333fa8ce63b56fbb078e7af1d0a14d2e60ebc38915bc3199f31ab04654d807"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
