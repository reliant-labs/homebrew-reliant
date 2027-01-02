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
      url "https://github.com/reliant-labs/forge/releases/download/v1.73.0/forge_darwin_arm64.tar.gz"
      sha256 "6b10d3c51454ff28f7ab0c3ee2568cab7624a5735b4bc029ff8ce6d08e36276d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.73.0/forge_darwin_amd64.tar.gz"
      sha256 "65c253612cca2102d867488e4cb9257c9f14ab42637fc86d4bc171e9315c74cc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.73.0/forge_linux_arm64.tar.gz"
      sha256 "2f8c5c70e76621822752ba86da26bcc32e46447f82e342a2529fdd9e1d2ad8a2"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.73.0/forge_linux_amd64.tar.gz"
      sha256 "09d083fa451874f7aa79fbc25ab7c49c6f9fa42cadf37150bbd3e7544d31ef51"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
