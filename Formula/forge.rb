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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.0/forge_darwin_arm64.tar.gz"
      sha256 "30b6c6f24a1992cce5b85022ad6c25054773b769108db6e079d11fa9a4e98afa"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.0/forge_darwin_amd64.tar.gz"
      sha256 "15f6dc222250677907b129fbfb3006ca94dce7970b9b3c058cd479cf8748a827"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.0/forge_linux_arm64.tar.gz"
      sha256 "03072b22d2aeaea87d9a6607636dea91b290fabec157ea9287363ae05d6e6e57"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.0/forge_linux_amd64.tar.gz"
      sha256 "9fe0ad8e9db9da768fb885fd046ade2d846229566b4b580638bc6b038fe90cc9"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
