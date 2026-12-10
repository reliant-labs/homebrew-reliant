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
      url "https://github.com/reliant-labs/forge/releases/download/v1.33.0/forge_darwin_arm64.tar.gz"
      sha256 "ae3566d094736acbd0e232e15024a2a5757b6717f86a8b0bc93fb9d868e55f7f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.33.0/forge_darwin_amd64.tar.gz"
      sha256 "3c0a7759756f096d3dd57843da8cd684453350fba100342ccaef0eac98891550"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.33.0/forge_linux_arm64.tar.gz"
      sha256 "7291fc208fd9f0edbf8325d476237cd2dd2efe3da4ec58ca59c71c65282c90be"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.33.0/forge_linux_amd64.tar.gz"
      sha256 "83af51e3085caee2b270272aed447b0e1e21dae245986317b7854ec1306b000e"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
