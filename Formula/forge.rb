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
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.0/forge_darwin_arm64.tar.gz"
      sha256 "129dffc45e547e3f9cdba4060f1f1595c8db31981972261a02ebddf63867dc8e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.0/forge_darwin_amd64.tar.gz"
      sha256 "59c3f7616a576435ac2513ae8f320dabcad468d23acf8709519881b1919cdb07"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.0/forge_linux_arm64.tar.gz"
      sha256 "e94ccc3dad3a8066c11c4ed3501d51a4bb922cf4215c4e79f7d6030b19578d5a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.0/forge_linux_amd64.tar.gz"
      sha256 "e15cec2c7b8fb9d84d69c5d67480919bf11a2bc7f5a99ba755170a7d8ec39f2f"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
