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
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.1/forge_darwin_arm64.tar.gz"
      sha256 "10f6f1e4510d673a04b429d6484376ce379b83b289891bddfd862e01872cf407"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.1/forge_darwin_amd64.tar.gz"
      sha256 "217b620000e2d9457042ccb2e1274f2eaab0e9660180f40f665ff630db1e6f55"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.1/forge_linux_arm64.tar.gz"
      sha256 "35cde1cce38a1a6c403b6351e2b58d73f74ae3d97105beb5fda39f4c577c4689"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.1/forge_linux_amd64.tar.gz"
      sha256 "e79102613232c55b2b1d477bbf0abcede1d4bc9ca1517e18b2121aa3ef7901d3"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
