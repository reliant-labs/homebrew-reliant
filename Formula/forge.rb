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
      url "https://github.com/reliant-labs/forge/releases/download/v1.57.0/forge_darwin_arm64.tar.gz"
      sha256 "e6b50d2158fd8782410d097f744d703cd63430f41ba53c35c5ad6b9da01c1809"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.57.0/forge_darwin_amd64.tar.gz"
      sha256 "4a1b7e719b2617f87c7bd340ce01cf8428422ea2b40fdee217c5120cda69d9d2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.57.0/forge_linux_arm64.tar.gz"
      sha256 "9d00e3ba605794b1d3e280fcc3bcda5dab1dbdcba5e4f6e8a7ab3bab39e386ed"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.57.0/forge_linux_amd64.tar.gz"
      sha256 "5f949332ea4012bd8a8268ab62ed90c42f6dcd7c98c6774efc79c0b6b5b3c8db"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
