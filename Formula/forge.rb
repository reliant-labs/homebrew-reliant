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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.14/forge_darwin_arm64.tar.gz"
      sha256 "f70a85cbdb7abda61374fe02bd4958872d2a579ed723619943b8836cbd823218"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.14/forge_darwin_amd64.tar.gz"
      sha256 "d37e9715a62d50f2f5dbcc003f4a89fa0759e7f316744e67dadb9941d51d5758"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.14/forge_linux_arm64.tar.gz"
      sha256 "26b2fdeec83c772a3827c6628fdc702c651c6cb0c78a37accda123b462b6f07f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.14/forge_linux_amd64.tar.gz"
      sha256 "241690473efde696ed5c75a532b7b6b517dc62551a4fdc9c6d19c2b6d393af21"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
