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
      url "https://github.com/reliant-labs/forge/releases/download/v1.43.0/forge_darwin_arm64.tar.gz"
      sha256 "2eb717eca39bec8226040518594a442c4bdc71d0677c869f98050dae4876bb65"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.43.0/forge_darwin_amd64.tar.gz"
      sha256 "f978ec4a0dea08f916b2a43ac9451d88af50cd2bd020730a2e88f163a2b75f91"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.43.0/forge_linux_arm64.tar.gz"
      sha256 "cd95c4d73c53f931777716666f4268db0cad42dd0afbdd17f4df0eb1db077ad2"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.43.0/forge_linux_amd64.tar.gz"
      sha256 "0c5f5effd6a65356563b8ec5fd48a80978ae3a50b1fbc724709184f9835780a8"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
