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
      url "https://github.com/reliant-labs/forge/releases/download/v1.63.0/forge_darwin_arm64.tar.gz"
      sha256 "b506064b3f5d97b9e88f4c490bddee78cd2695666abb78e2f5f31c1f131fd101"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.63.0/forge_darwin_amd64.tar.gz"
      sha256 "7e07225f1c165e317de1119199decd7528e965e8a0551c7e223ad357ed5f27eb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.63.0/forge_linux_arm64.tar.gz"
      sha256 "46de3edd0eca2430644db42783ead618a5f561033c29094109f4826dc0039d28"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.63.0/forge_linux_amd64.tar.gz"
      sha256 "b6931f0abcd76c8a587a8e25b42c3cd8b55a4913cc284c2be62ed659e16aad60"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
