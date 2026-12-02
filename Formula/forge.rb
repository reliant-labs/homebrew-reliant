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
      url "https://github.com/reliant-labs/forge/releases/download/v1.25.0/forge_darwin_arm64.tar.gz"
      sha256 "98e495aee3056ddfb6d72acf983f31d49b7c588d94948127db2c20031c67cac1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.25.0/forge_darwin_amd64.tar.gz"
      sha256 "6b50fb0185eb42e58d45925bfabdbe63771baf65aae3a74acd6a03ef81e8cc57"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.25.0/forge_linux_arm64.tar.gz"
      sha256 "d95b92d94bd7626d7697759b2cc24835cd6a3831a6b28dcd7b56dbe89df32e65"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.25.0/forge_linux_amd64.tar.gz"
      sha256 "283f89689dc1810865339579174a4a2cec8f5a3a534a32aaeaa6e6a428b5d162"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
