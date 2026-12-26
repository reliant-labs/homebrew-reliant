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
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.3/forge_darwin_arm64.tar.gz"
      sha256 "87fc5480b7fde6bf357d6d0640b8ec19f8b04eee6c773b94f7872d317c3cf3eb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.3/forge_darwin_amd64.tar.gz"
      sha256 "6b774f4e40201b56367c1610b858ea19efb5992f88f7cf1bf3ab4df171bef048"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.3/forge_linux_arm64.tar.gz"
      sha256 "a418eb861b8988f5ce1ab4d1eda6d30cf2c2d43ed7eb79d3e4659ba1b8113884"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.3/forge_linux_amd64.tar.gz"
      sha256 "279e7ee457b5c7c49e3c5fb19575c3747c51315333b590bd7b8108672f50b430"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
