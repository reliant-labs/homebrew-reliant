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
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.1/forge_darwin_arm64.tar.gz"
      sha256 "820b09e7820b9f3dfdb71849cc5a54cc1ae38d4c67508881f42e4a5a8e06ea9c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.1/forge_darwin_amd64.tar.gz"
      sha256 "23b52e25e77d3b87557e844ab8e7abe2ff3fa57c3e1bbb8e94dcef163746e17e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.1/forge_linux_arm64.tar.gz"
      sha256 "41f550ee0e91c823e997b11e744c87e620481ae825ef30a49ca91572e6e46803"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.53.1/forge_linux_amd64.tar.gz"
      sha256 "c1824a15c9ce0b200b2f6f41e6814aa56c49dba1efa5def9cc1737eaa035d3f4"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
