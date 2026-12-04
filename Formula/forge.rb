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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.4/forge_darwin_arm64.tar.gz"
      sha256 "495b1daa2e043ed105f5fb9298b056d429c4c2a3cb7197ed404d87aec7bd15bb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.4/forge_darwin_amd64.tar.gz"
      sha256 "56c146c283865e6112cf65981e2ff2ef90e9ffb9a2e77f335f8becfcc372aa7b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.4/forge_linux_arm64.tar.gz"
      sha256 "6781c4f4acd0584976c5326d0a925e709db2044a2a22b1d4f227c31122095fef"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.4/forge_linux_amd64.tar.gz"
      sha256 "2373254a9437f4b09fcbeee72ced26ccf88e8517993c27ac9eb33edff095aa78"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
