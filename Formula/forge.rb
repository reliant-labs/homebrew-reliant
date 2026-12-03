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
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.1/forge_darwin_arm64.tar.gz"
      sha256 "a0d66ed289aa0d79aac71a79d6e4bc6118c8754fd972942f39233c7a65b431a9"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.1/forge_darwin_amd64.tar.gz"
      sha256 "1736f077334289c70fc2ee5f7b07e25a9a0d3e672fa458d1f0e096d1dbd28365"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.1/forge_linux_arm64.tar.gz"
      sha256 "213e9091322af24c6085b93473f8b27700ff3e3d78107d244610d5ae0886c256"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.1/forge_linux_amd64.tar.gz"
      sha256 "66370fa32bc82174fee9b475a59600a62b4990671c4b3fd6e9136b77b19d048d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
