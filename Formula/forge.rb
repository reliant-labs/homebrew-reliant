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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.0/forge_darwin_arm64.tar.gz"
      sha256 "c1fe6ed4c5eef15cbaa4e2027270153095616404dedfdc68f70c1605d4f22aab"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.0/forge_darwin_amd64.tar.gz"
      sha256 "da8c2226bdeb388b9223795b5765cfb64a9c13dd2b803e5c6d6d325635f72751"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.0/forge_linux_arm64.tar.gz"
      sha256 "db4c121a06946e667864065334fbeb31ae0552a44fdcc6f8a94dba2fcb8f0064"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.0/forge_linux_amd64.tar.gz"
      sha256 "e43dd68d9da15b18429a6cf2229d66a854ac34f7e36e09a9f0cb9be8070f36cd"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
