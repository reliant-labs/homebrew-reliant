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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.3/forge_darwin_arm64.tar.gz"
      sha256 "7e243ddaf68a6ca926ca99e3e1bb902ce3efb29d7f315e45d8ef17359e15ab76"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.3/forge_darwin_amd64.tar.gz"
      sha256 "2af33feef3c1a7fb9b3d0330504f400e9f1392f5029968ae465c6f258ba06f17"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.3/forge_linux_arm64.tar.gz"
      sha256 "cd5fa28ce4ac7f5ad1f7bc6296ab83d8fe13d0e07b15fbf72eeb5f4cd44422eb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.3/forge_linux_amd64.tar.gz"
      sha256 "cb409bfbbeeaedc22e233dc57ce83477e3d4a2375c645f2e2278ae943ccfafd5"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
