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
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.1/forge_darwin_arm64.tar.gz"
      sha256 "7e83f63e612c5c9d933d45a84db652ce8a3d7b28dff5b7c8d365376e44932f3b"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.1/forge_darwin_amd64.tar.gz"
      sha256 "577b12d86269b0bdb867c1fa290bfb79095f410b33e542fd42b2e42e5c8f48c0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.1/forge_linux_arm64.tar.gz"
      sha256 "25cb162cc892dc65cb687e9271404c065b4e8a790bb726491a586df3f12f6843"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.41.1/forge_linux_amd64.tar.gz"
      sha256 "93e094a56494a46427e858056110aec5125c31b70da64cc303a1e79da7283604"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
