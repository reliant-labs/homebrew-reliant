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
      url "https://github.com/reliant-labs/forge/releases/download/v1.27.0/forge_darwin_arm64.tar.gz"
      sha256 "18656a9d438e910b3e1783b3c0d6c87de6f8a7b3a0d96d1dd9545d4e70181e39"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.27.0/forge_darwin_amd64.tar.gz"
      sha256 "76de796bda46fcb76296aed72db0ef0ef5d9e15f5114906e92aa2ae076efc63c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.27.0/forge_linux_arm64.tar.gz"
      sha256 "821ef1a1317a2d71211e30d2297425633e7767270a174b38bcc16c128bc2a8ea"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.27.0/forge_linux_amd64.tar.gz"
      sha256 "b490afde5d614a164a8a434904b6baeca3358b4ad377c63eb5406ccbd2189c44"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
