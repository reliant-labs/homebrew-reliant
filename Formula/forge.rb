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
      url "https://github.com/reliant-labs/forge/releases/download/v1.54.0/forge_darwin_arm64.tar.gz"
      sha256 "88f5469cfef21f3ac089a5091cd7c5048c260ca526845dc0d9ed7ecb2ab1f6ce"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.54.0/forge_darwin_amd64.tar.gz"
      sha256 "46de830bbda86470fa97ffe6a2afe93f3d919d8848bbdc62c5c1452010a3f700"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.54.0/forge_linux_arm64.tar.gz"
      sha256 "e4f6c7ba8514a756fa75c2e47b5021e123a160a0fd14cb7e7b64ff4e7e1944d5"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.54.0/forge_linux_amd64.tar.gz"
      sha256 "141fb110c1699f310fe1b8f2a951b291a3cac2c3f6632447ec10aab3f054117f"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
