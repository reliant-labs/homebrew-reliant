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
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.1/forge_darwin_arm64.tar.gz"
      sha256 "7412ea8f7adb11593e2379ceb7e1c0f4f79d0420c43e2a96c77703e66070594f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.1/forge_darwin_amd64.tar.gz"
      sha256 "ea7c27fbfb5f49ca024ce04f4a7df7e6d43cb44da79ff11a5c1a2595b34032d3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.1/forge_linux_arm64.tar.gz"
      sha256 "11dd3248eeb4c98aa136745956b3fc50a87d209218e7c6978ddb793d7086a10b"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.62.1/forge_linux_amd64.tar.gz"
      sha256 "1baa34581e9b0e37e5996c49018433cc55514288b85e81aa71c65b6e3f6a4902"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
