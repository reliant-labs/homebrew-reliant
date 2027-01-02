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
      url "https://github.com/reliant-labs/forge/releases/download/v1.74.0/forge_darwin_arm64.tar.gz"
      sha256 "a2b1f503bb17c48f42923484cead34be11e7ffe7d15cdb2db76db69311e429a2"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.74.0/forge_darwin_amd64.tar.gz"
      sha256 "30c246780dd16e8b51d0361d251f05567c8c47750a9f34333a1eee69e717e0bc"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.74.0/forge_linux_arm64.tar.gz"
      sha256 "c21c371f6cbf7cc7fee8e411d546527ba7c09186aa4ee520bd56610058ead6f0"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.74.0/forge_linux_amd64.tar.gz"
      sha256 "87c405fa5b8f28717cecb4fc63f6d2dc73290e8face8acd5985032818ae59448"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
