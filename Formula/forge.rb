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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.18/forge_darwin_arm64.tar.gz"
      sha256 "8825212a0b0529c2377aef0de0f630b317a409064529ec0bd6397eef4026d90d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.18/forge_darwin_amd64.tar.gz"
      sha256 "c257b868d947f262ffe867b053ef5133f3665a82d6b5912a9204e17162ba0461"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.18/forge_linux_arm64.tar.gz"
      sha256 "1ddd1cf84e3d127cafd4f8277f7402638afff5bc202ce9dc9be2d3f6531b2448"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.18/forge_linux_amd64.tar.gz"
      sha256 "f9c9153c4ba60017a712b53e531394c9673d9e2e18cc4413dcb078b6fc8c927d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
