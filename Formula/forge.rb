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
      url "https://github.com/reliant-labs/forge/releases/download/v1.34.0/forge_darwin_arm64.tar.gz"
      sha256 "e1228a55f95350b4c5ce2c713c5398b40601b120b548687d3d3e3d6273a97b72"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.34.0/forge_darwin_amd64.tar.gz"
      sha256 "edb6a1189e32155a5d6c501508f91955f57cb7cb6ee32fea466f52d118618c65"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.34.0/forge_linux_arm64.tar.gz"
      sha256 "65959b3153a8a00969146717a79da8d5d661432f31d4f502f52f6e2bcd6e37cd"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.34.0/forge_linux_amd64.tar.gz"
      sha256 "73aab5eeaf866733245b9735e39c57efa844e34d3239a36013ec1dd29cbea43d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
