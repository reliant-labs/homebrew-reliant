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
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.2/forge_darwin_arm64.tar.gz"
      sha256 "052d2ee8ed207f2848fec03769325a4575136289312686131e0a2ed4b8ea237b"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.2/forge_darwin_amd64.tar.gz"
      sha256 "234cb8798511750d480cd27653ac61549814e81624e7915a732db176b88a306d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.2/forge_linux_arm64.tar.gz"
      sha256 "420c83cd648aaa90043f2020355bb7ae07960eb59236e01ddf44e32c178a5970"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.2/forge_linux_amd64.tar.gz"
      sha256 "2f9f205300ca01edad32d577e2646ff56952d1f452f3398014f605fa29933eb4"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
