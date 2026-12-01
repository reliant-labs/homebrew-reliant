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
      url "https://github.com/reliant-labs/forge/releases/download/v1.19.0/forge_darwin_arm64.tar.gz"
      sha256 "504da396657cb89b673e33cd559856beb2287880a01b4dc1df24994dd01c3ac0"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.19.0/forge_darwin_amd64.tar.gz"
      sha256 "3b2a3a04115883e56a83ddc2038493d3705eaea1c6c75be76ba99fdb3ea9026e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.19.0/forge_linux_arm64.tar.gz"
      sha256 "87d583da21c0ddfa14228f49e2390fa0a7f16ef0a2ce652107c750adf1e9ad9a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.19.0/forge_linux_amd64.tar.gz"
      sha256 "2c083957dcc63821ee098a0538cedf4960f934891fb670585d85021cfcbbd4df"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
