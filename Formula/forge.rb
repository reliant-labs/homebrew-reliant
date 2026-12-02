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
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.0/forge_darwin_arm64.tar.gz"
      sha256 "5c1da65ec1d678a8a9ec77294b14f6bffc242b33def6f457d264c38628c8d069"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.0/forge_darwin_amd64.tar.gz"
      sha256 "15fbd4a54b50acba1e0d31f3a87cc9d787b9b7bf812497b30a960678d8ce7412"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.0/forge_linux_arm64.tar.gz"
      sha256 "ede20caa3812473a4b4e3798155fb741982e7be839f01dd1c76a4dbd657ae52f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.0/forge_linux_amd64.tar.gz"
      sha256 "43cb0b244870b1976d109ef4ff6f64773a75158ba882a2dddb88436dc96f4d0b"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
