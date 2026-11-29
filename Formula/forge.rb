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
      url "https://github.com/reliant-labs/forge/releases/download/v1.14.0/forge_darwin_arm64.tar.gz"
      sha256 "ddfc2d08fe00041f24d95e203066bc645e250b01467386e8b34e88c521682ddc"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.14.0/forge_darwin_amd64.tar.gz"
      sha256 "a3faba95e5a976b0fa1319a80078656a6ede4f2ef5e70e0d4d434e573dea2d1b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.14.0/forge_linux_arm64.tar.gz"
      sha256 "4c8b3f7beabec2e3f5a65cda8664197f4cc416bab97d29c84c46e1a3805b6b7a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.14.0/forge_linux_amd64.tar.gz"
      sha256 "ba87de38e96758eadde4b1fd0be7d8395730841bdfaf75b5112574fb1be9b3fc"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
