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
      url "https://github.com/reliant-labs/forge/releases/download/v1.26.0/forge_darwin_arm64.tar.gz"
      sha256 "3b27fa3733d252e99c5ce403a05f8d0c588a4610ca6f25d1377fb167588370b6"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.26.0/forge_darwin_amd64.tar.gz"
      sha256 "67433b0b3addc70baddd118e119e8e9584fe3daa01916ee29000861763b6b04f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.26.0/forge_linux_arm64.tar.gz"
      sha256 "d5beb06034007d81219a9336a9794b6bc6ae4fb0c3266a31c99535402480d436"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.26.0/forge_linux_amd64.tar.gz"
      sha256 "b96331cd9057c0228c7ce064a1c71c2f6b202a1a2b811e7683dc5f2ce4a1911c"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
