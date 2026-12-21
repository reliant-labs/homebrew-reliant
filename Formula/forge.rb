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
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.0/forge_darwin_arm64.tar.gz"
      sha256 "4b0cd40ee445526773b317e741a549d66f8c25ea4b7ef1079673044121f1cc55"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.0/forge_darwin_amd64.tar.gz"
      sha256 "ed5bcaa8bfa8d31f71c938aa04ace1c0dba49ade66064f9574474a676d9769d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.0/forge_linux_arm64.tar.gz"
      sha256 "b4e61ab65bcf9ad914f3543f11ad61757ce773404e6582aa590c7863256b84db"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.0/forge_linux_amd64.tar.gz"
      sha256 "e5673c359eced4161e9193a8a2b664d2a362ad503802b7aa31fed07f0fbceaf2"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
