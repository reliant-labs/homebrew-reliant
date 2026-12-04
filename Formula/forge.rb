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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.6/forge_darwin_arm64.tar.gz"
      sha256 "f1e1d4665b087e28e3c6bdabd861362617caeb8f34402c45f7e4feccfe6d59ce"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.6/forge_darwin_amd64.tar.gz"
      sha256 "73251012dc14270f9a47ecb1a06241b49c8cca7ac8b6db87b5f35bd3e02ec84c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.6/forge_linux_arm64.tar.gz"
      sha256 "9e341f8566db2a56555b362745823df24846f5738a6405fc691ffdbcc2d2da67"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.6/forge_linux_amd64.tar.gz"
      sha256 "6036f4a8ba80521b752669517b188b769de55084633ce68be369ba53875265d8"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
