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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.8/forge_darwin_arm64.tar.gz"
      sha256 "bcca6524d00652f2a487237728bb0a6869c79b6a9541ed2c16b06cb3940d9015"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.8/forge_darwin_amd64.tar.gz"
      sha256 "64f937aaab0e773cb8c2165c69b8b7820682a761188c92471741fc9eabcee910"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.8/forge_linux_arm64.tar.gz"
      sha256 "2f89d1a62291cbefd82fbb05786bc41362ab43da5ace7dbd5bc280c3ff7b10af"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.8/forge_linux_amd64.tar.gz"
      sha256 "de78a80a79bc53b0569a76c34a83fef6a8843f917f75e01cbe9925c8f48c100a"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
