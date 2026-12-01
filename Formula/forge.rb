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
      url "https://github.com/reliant-labs/forge/releases/download/v1.22.0/forge_darwin_arm64.tar.gz"
      sha256 "05b216d06875ecdfcf9554c8e431a7af85164ee19b33e8ac0e0f460b1ed5603c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.22.0/forge_darwin_amd64.tar.gz"
      sha256 "3404d50ae7ee4934bfbf47d75c6c259ea27955c26021ae1e9f30020b905eaf84"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.22.0/forge_linux_arm64.tar.gz"
      sha256 "801ec12e826ac957dae3f07c34cda5339ab71f3efca918c6935031be6207dba3"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.22.0/forge_linux_amd64.tar.gz"
      sha256 "8b917e49bf241404bd677b9c4e532f4edd314f4493baecae05e448f362b0522f"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
