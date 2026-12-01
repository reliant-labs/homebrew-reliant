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
      url "https://github.com/reliant-labs/forge/releases/download/v1.15.0/forge_darwin_arm64.tar.gz"
      sha256 "34d8cb0548b4e046bd716912356aeb7a8f9aa74fe9a29e7bc51e48818e74d6e5"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.15.0/forge_darwin_amd64.tar.gz"
      sha256 "44fced534eaaef74cfc774cb00cf05be39f1ed5da476d6eeee2d523bea4e828c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.15.0/forge_linux_arm64.tar.gz"
      sha256 "9496b71749364cf1d2ff446f5f9634805c52c092e18f038381749737f5ab6976"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.15.0/forge_linux_amd64.tar.gz"
      sha256 "ec613edeb663d999aa3f5cd1458356dca3a0c114dfe6a7ccbf9211e83d8ed537"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
