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
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.2/forge_darwin_arm64.tar.gz"
      sha256 "7ac768bf15a5bfe1d9dfe422a0df99ac9a55138618fbd895c80f5ce51ed64e92"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.2/forge_darwin_amd64.tar.gz"
      sha256 "f605927d16d5a68e1b4c4c13be5c0e522d67ec3ce68e91617a02a1a43cca0168"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.2/forge_linux_arm64.tar.gz"
      sha256 "b4497f2c2d1a10153d8da4623df1bda21847fc6ae564d2f30c4c50dd4bc33e64"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.2/forge_linux_amd64.tar.gz"
      sha256 "627806bc4e6606624c3745470c3c8d7064a87e64d89861da54e62494cab169c6"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
