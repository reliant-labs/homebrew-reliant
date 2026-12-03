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
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.3/forge_darwin_arm64.tar.gz"
      sha256 "731359545117ec8f5dd30d8e940dca101b4e936e96652a85859a57c369b1c8aa"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.3/forge_darwin_amd64.tar.gz"
      sha256 "1023a493f55e6e3e1a2b43663ccf0ecf98411346b262dea7725d23f88bb7a9c6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.3/forge_linux_arm64.tar.gz"
      sha256 "4df2cb0b05ebdf83a62539edb7ebda9a437b8cb872c09e515c0e485e5164a475"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.30.3/forge_linux_amd64.tar.gz"
      sha256 "daf8680f362ad27a5538b5e91f277a5b1cdcfd6cf41771c4dcdabe339e6497f8"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
