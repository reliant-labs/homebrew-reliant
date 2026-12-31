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
      url "https://github.com/reliant-labs/forge/releases/download/v1.65.0/forge_darwin_arm64.tar.gz"
      sha256 "121e1f5ae09026f8ec9b6ac63348fabb0a0125dc0cd8fb2bd00f28ae415bfe0a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.65.0/forge_darwin_amd64.tar.gz"
      sha256 "e2e41f0fac66dd0fb99dd74aeb2b120d95ee3542bf0ceccba5a7b1438bd5dacb"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.65.0/forge_linux_arm64.tar.gz"
      sha256 "4c8bc820783dd9dfd42c8c1a66fea7a962b66bad47b320dc1ea61d4a24573e0a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.65.0/forge_linux_amd64.tar.gz"
      sha256 "b1f9373bb57b0b3e7921a508a5969c4a358217078991aa445ca699fafb778b22"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
