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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.11/forge_darwin_arm64.tar.gz"
      sha256 "b07ed6d0b8d209fb9b67dd41cf17af9f2310c20ac2df30990ae7e7812e00742a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.11/forge_darwin_amd64.tar.gz"
      sha256 "7d92e7c5ad8c4aef452f83d9925c0f162a11f95e77687052b55889e7ae0e2a5c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.11/forge_linux_arm64.tar.gz"
      sha256 "5087c55d2313440c3ae35dfc84bc279378fcd8c0d70ae0ce90354db7e8c0844f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.11/forge_linux_amd64.tar.gz"
      sha256 "8d89a52eb738cb7f074171240dde466c84935fd2cc3b343b90a443c6593047c7"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
