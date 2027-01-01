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
      url "https://github.com/reliant-labs/forge/releases/download/v1.68.0/forge_darwin_arm64.tar.gz"
      sha256 "a187dc404e20e11d0a4d6c74220143e157046822a0119a18a278c554bd76846c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.68.0/forge_darwin_amd64.tar.gz"
      sha256 "8742166097b346bba988f721a007ba849e2908cd9e377a702093dec64c1b1061"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.68.0/forge_linux_arm64.tar.gz"
      sha256 "5b89da4a4782cb99361842254125fdde89640beec83659299804e76be335e147"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.68.0/forge_linux_amd64.tar.gz"
      sha256 "57b0818b3e7f88acf38db63d0f8094443a3bae3faaa3cb84f2cdc766daabc21a"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
