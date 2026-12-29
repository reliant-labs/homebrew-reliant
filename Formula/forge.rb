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
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.1/forge_darwin_arm64.tar.gz"
      sha256 "d5d853e9b7be36ab0cd129b54f77cc9799f8e443073e2b31bfa8eb7e5f78470f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.1/forge_darwin_amd64.tar.gz"
      sha256 "d0fb213358cc8a617f30c513e3ddfbc99eff3740a44a4cfd1c81d0788c24b5ff"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.1/forge_linux_arm64.tar.gz"
      sha256 "8f848bc674107872de2261fb4f3f3a6d53f12d0d7b8c03317c4a3637490fe7e7"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.1/forge_linux_amd64.tar.gz"
      sha256 "05312b8133d730030575ea2d8bc59f35962758a19309c06187ddf7b3d09dda7d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
