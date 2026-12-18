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
      url "https://github.com/reliant-labs/forge/releases/download/v1.39.0/forge_darwin_arm64.tar.gz"
      sha256 "01a80e385e1541d484bb38257c11ce0d2ad2f6e203a236a9b3d9f3be3ff37a83"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.39.0/forge_darwin_amd64.tar.gz"
      sha256 "3c9218357fa3cc90f94e0cb8f9a6e0dd7efb239f659b4b934c29b1c3e1db905a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.39.0/forge_linux_arm64.tar.gz"
      sha256 "8cf78e1fc629ceb8a728d105179f9f16149932e86a0be4dd85307d9144ac4eac"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.39.0/forge_linux_amd64.tar.gz"
      sha256 "1fa56c9219f23813745d40427bf6ee6e1e8beb492bd3c41959522f960d250b7a"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
