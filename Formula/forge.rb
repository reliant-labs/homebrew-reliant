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
      url "https://github.com/reliant-labs/forge/releases/download/v1.64.0/forge_darwin_arm64.tar.gz"
      sha256 "8fa694d6f24132511d129c503492def3be86725d4a5dc04d2c1931e13dfbc720"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.64.0/forge_darwin_amd64.tar.gz"
      sha256 "9adb90b617704f67cea07982032f0a694a7a6e6d7fa952bf8a8c1faf34e1af62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.64.0/forge_linux_arm64.tar.gz"
      sha256 "fffb58d2c0e6112d0b58b9472dfe643de7b5c42fa5584d78de9f1c32e7931053"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.64.0/forge_linux_amd64.tar.gz"
      sha256 "351641cd3b6fec91061fd29a6cbe3cd79700f2a8ae4df6bd5d7dc4471a98c899"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
