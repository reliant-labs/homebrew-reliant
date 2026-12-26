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
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.0/forge_darwin_arm64.tar.gz"
      sha256 "e8b0265b1237c96ab86efb824a890e33165d9799cc6da0a921ba9b6b2fafcd37"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.0/forge_darwin_amd64.tar.gz"
      sha256 "53b7b2b0c7fe9b520657c13eefe0365d8e582fde68766d342e71f1c5c18e6f5e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.0/forge_linux_arm64.tar.gz"
      sha256 "25d562ceef264146368db6fc5ae66e8af1cd5414e1b74868ce554666a657d082"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.58.0/forge_linux_amd64.tar.gz"
      sha256 "2f45735019ceade703c108bff5cea598d7ada6835b844daee21881b469888050"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
