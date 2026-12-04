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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.9/forge_darwin_arm64.tar.gz"
      sha256 "35dd296f02f171484e60ce3d7c3c09f4421d483053222df897b0cc6ca024bf59"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.9/forge_darwin_amd64.tar.gz"
      sha256 "87c06da1443804325c268b17339dc88bc60ab0b33ef7c13073ef18eedaa28213"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.9/forge_linux_arm64.tar.gz"
      sha256 "049115b05de6df318f6e0842262df25adc21f61d96d1caf2ce6230c9657b3e3f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.9/forge_linux_amd64.tar.gz"
      sha256 "e4b3fc55d86f6552831253d7ebaaf2bb7639a45af4aab90d4e9d611000a7ee13"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
