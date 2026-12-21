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
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.1/forge_darwin_arm64.tar.gz"
      sha256 "7e5f500fd00fb3fddb898e224ed2a116ff4c8ffbabc9312370d1826f5103979d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.1/forge_darwin_amd64.tar.gz"
      sha256 "a4fac7f23e3b0ebb30cb0dad9265b1ab339d4c44e7a8384dd872ce404b10dc2f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.1/forge_linux_arm64.tar.gz"
      sha256 "bdbd707060120a94adb4da63bb7d4719332b4f07f514123f871a1ed03f20220d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.47.1/forge_linux_amd64.tar.gz"
      sha256 "7db97fd9a30916c8c0b8a00edb417dd2c392bf973095c64e6a2654a4dc043db5"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
