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
      url "https://github.com/reliant-labs/forge/releases/download/v1.45.0/forge_darwin_arm64.tar.gz"
      sha256 "cb6fcbff1b63b4d3466c2b013e6f2f32af7187ce1fbe04643f18f29393486572"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.45.0/forge_darwin_amd64.tar.gz"
      sha256 "273234a3b4474129eee90606854df5b269c83982e6028f7059ebba004a0be8b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.45.0/forge_linux_arm64.tar.gz"
      sha256 "e9289d0c7c0675e9a55066af7e47609d9497107fe8bb79b13346e0c5d66226e4"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.45.0/forge_linux_amd64.tar.gz"
      sha256 "cee160a6947a842bde1f4432cf939a956fd4cbd433ef2db45b01b085f60a5179"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
