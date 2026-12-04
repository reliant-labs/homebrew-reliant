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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.5/forge_darwin_arm64.tar.gz"
      sha256 "909c38fed92dfd1eee77bd945d9ab851374d16c03a44f631e25e9eb2f7e1ccb7"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.5/forge_darwin_amd64.tar.gz"
      sha256 "ea5ba0b1568f91fa11f2cdd069cf96fcde078ccf0ad053e2bfc918f7483e4154"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.5/forge_linux_arm64.tar.gz"
      sha256 "f8d98db3f6a35d43e6842f4dd264528313ebe904ddc9e0add9bc8d7626dded14"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.5/forge_linux_amd64.tar.gz"
      sha256 "f2b32e63abc25d5656ebf3d922d2bda3b7033687f8b80af467c5d8f75b608334"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
