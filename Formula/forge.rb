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
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.1/forge_darwin_arm64.tar.gz"
      sha256 "d39a74480005e8daba5a6f197c16fe174fe72e352e846a4ed6e25007fdc1dcdc"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.1/forge_darwin_amd64.tar.gz"
      sha256 "0c0d93b0a3ceac73f58d494af8d2ee3d89c45d8bc9d08a224de194d0d68f43ea"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.1/forge_linux_arm64.tar.gz"
      sha256 "f40c93aa52fbee71d473872e004bbf7585ca6fbcc02c4f3f9a36783c74adfdad"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.1/forge_linux_amd64.tar.gz"
      sha256 "880ec4a3ab684417a11c76849528401654181fad7a10cf665555d5a1f51f69b9"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
