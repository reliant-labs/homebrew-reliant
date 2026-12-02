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
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.1/forge_darwin_arm64.tar.gz"
      sha256 "ee5bfa7dcea90b528d07e703d4dd3889efe0beb1fc0f11db53fa725d57b95859"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.1/forge_darwin_amd64.tar.gz"
      sha256 "4b4fb1fcc5bdc145d263bf00f03c1b87ab5a7577f30811f2dec6d05369f5071c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.1/forge_linux_arm64.tar.gz"
      sha256 "af1cc88e6aab091dbc3c36ee86809e4cb5eb913eb7ee2c15ef142de8131570bc"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.29.1/forge_linux_amd64.tar.gz"
      sha256 "9271a3829913bc2b88531604926c14a6528718c0b4f939bd3c9d731e39dadf3f"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
