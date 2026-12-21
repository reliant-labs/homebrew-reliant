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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.3/forge_darwin_arm64.tar.gz"
      sha256 "a0405e3c27ce8e09a44e0bea650180eab97403be2317941efde285ba01696f49"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.3/forge_darwin_amd64.tar.gz"
      sha256 "897156940c21566fba4ebed17edb029e7c7711dc5c5aac1f6ce1c9f618ff2552"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.3/forge_linux_arm64.tar.gz"
      sha256 "6b6f10dd874aa7cb526b132769b894591d02f94c6ee7c9afb9b2cc77c4d4e857"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.3/forge_linux_amd64.tar.gz"
      sha256 "f67fd0310f59b373cbe4da64540da107b155ed914fd518c9991532d7540a9529"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
