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
      url "https://github.com/reliant-labs/forge/releases/download/v1.60.0/forge_darwin_arm64.tar.gz"
      sha256 "4b66f74389ad3bc2c4522f35358843ddda309846a1dbb174c29e0b961827ee2f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.60.0/forge_darwin_amd64.tar.gz"
      sha256 "631e0f6f565614f37914db3a26ccdccf2adfef5b326f02153e3d22a7658ece24"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.60.0/forge_linux_arm64.tar.gz"
      sha256 "6ea42456f312e57cf7e002a00f544d2c5e8e2f5a5e51a4a0e7ff2bbe04b31722"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.60.0/forge_linux_amd64.tar.gz"
      sha256 "0c436dcd464d86b5132cb82999437bcae9e23332fc79feb30099174d33bb99cc"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
