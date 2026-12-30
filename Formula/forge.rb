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
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.0/forge_darwin_arm64.tar.gz"
      sha256 "21a7ef4ab3c14ff8950e9d8fc37a6647989ddbf2478580928cfcdb6de8abafdb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.0/forge_darwin_amd64.tar.gz"
      sha256 "25f0d8977c19ab29ff1caef764f4ff1ba155c5104c7c21d5d7076f45419450f0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.0/forge_linux_arm64.tar.gz"
      sha256 "5bde97baebc9e8d8b4fb7c119a298234771b6b795b9e8e0ef4d842be09760c6a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.0/forge_linux_amd64.tar.gz"
      sha256 "d6b56416c77dc20e5c6b8e0e56c5d532579c64607577582239d105ba9f98db9b"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
