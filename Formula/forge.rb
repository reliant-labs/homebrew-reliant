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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.15/forge_darwin_arm64.tar.gz"
      sha256 "6ba75c0beeaa901f33127c15f6ad1813a971cbd2ef42906ad577e656d24287e2"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.15/forge_darwin_amd64.tar.gz"
      sha256 "a51cfb92a3aba9011148d1e1677dbe466f2cef8821a787e70122dc7e41e0b720"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.15/forge_linux_arm64.tar.gz"
      sha256 "447799e61f9c38f5a0e9c5252ca72f634d820042177edf966e423fc004518184"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.15/forge_linux_amd64.tar.gz"
      sha256 "5ee3b065afa5cb9d8f4b5dfb17324d163932365950026ebb2db86e88c30e23ac"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
