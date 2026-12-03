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
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.0/forge_darwin_arm64.tar.gz"
      sha256 "7c71106ab60b4922b278cfbcd7879c5350501f3cb768ed806cbf9d2c9e0bfc32"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.0/forge_darwin_amd64.tar.gz"
      sha256 "0d4118ab1f84ecd065f3aaf7ebfd5edf2d9ae81d92b2b1c353073fb923804135"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.0/forge_linux_arm64.tar.gz"
      sha256 "0c1e61fc2bb18ccf24f19305342c03d644c3a6580c259b919cf741ad16d01d94"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.0/forge_linux_amd64.tar.gz"
      sha256 "c61b794f079e6581d6fd406049771bdb83cf7b754283b21c3de25f09e310ddae"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
