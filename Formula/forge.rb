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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.17/forge_darwin_arm64.tar.gz"
      sha256 "e880e7543c9798085e44fcbcb9e75d5364ef3850d7e915c3e73819e00788b0b8"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.17/forge_darwin_amd64.tar.gz"
      sha256 "fef3ba2552a555da8fced287cf8e605f430ae6d96817a7991af3ed896368e6b0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.17/forge_linux_arm64.tar.gz"
      sha256 "b2142b6816f0567aa874d87b17d7e4826b2e4bc826f0d212c1d30969c23b09bf"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.17/forge_linux_amd64.tar.gz"
      sha256 "6634efe8eaa0f87df39e8ed21599db11983c44577e8d1cd757bde913a677010c"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
