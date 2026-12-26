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
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.2/forge_darwin_arm64.tar.gz"
      sha256 "389f7065d622cf70b0b28232041850565ada307649d04586f1107aae0fe4db90"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.2/forge_darwin_amd64.tar.gz"
      sha256 "1a013c4d69c4487121d4be00a605912b021b508f838c67c91bf2450abd91cda3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.2/forge_linux_arm64.tar.gz"
      sha256 "1c253de69454520e55f5b4191b44a1c3a328711c9064f2cfc552b96c5af3cb81"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.2/forge_linux_amd64.tar.gz"
      sha256 "c6ba0d61e2363a3f0fbe6bb7e3f17d8d3721646cc5af91794a31311d6c712ec7"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
