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
      url "https://github.com/reliant-labs/forge/releases/download/v1.23.0/forge_darwin_arm64.tar.gz"
      sha256 "d9dce816ab2ace1f7bedfaeb7b096635fcc830a6d4d9deeee3831928e5ca8824"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.23.0/forge_darwin_amd64.tar.gz"
      sha256 "c9a555cbd2e051ddf408873b1c6c24c79647f7b1962d591cb43d5cbb3062fe31"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.23.0/forge_linux_arm64.tar.gz"
      sha256 "41bd88c1ad79577d9b7d5806366b47d2c01c8dfb688342d782f65d312c3eca55"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.23.0/forge_linux_amd64.tar.gz"
      sha256 "10ed1a6643388d1b6501f9c8ad4f8cb4db0f0df13fcd9e993d310efa9904d030"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
