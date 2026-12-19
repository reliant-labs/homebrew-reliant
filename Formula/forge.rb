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
      url "https://github.com/reliant-labs/forge/releases/download/v1.40.0/forge_darwin_arm64.tar.gz"
      sha256 "1ffe177ad6fe1d4f0130846b9e4e124a2226df8f74952df5320b9ca750c2fd72"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.40.0/forge_darwin_amd64.tar.gz"
      sha256 "e13e6b279aba621a02379d4daf980e6a0fcfed7f3b7d5b8ef2f7fb1a063750ba"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.40.0/forge_linux_arm64.tar.gz"
      sha256 "42296066ceea99398c07363d77aef519c6d0b82b74dc543de1a14634d2e237bb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.40.0/forge_linux_amd64.tar.gz"
      sha256 "c8ef468982ab2d62970ee517b75283df2756bc1a443a88866e9c28564a67e985"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
