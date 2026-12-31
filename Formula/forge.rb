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
      url "https://github.com/reliant-labs/forge/releases/download/v1.67.0/forge_darwin_arm64.tar.gz"
      sha256 "cf416964f5b92f8567766d0df880acbb1e99eb7413692506b6ce4737180f3d6f"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.67.0/forge_darwin_amd64.tar.gz"
      sha256 "6b6d0e47138a43e2035e4d9ace1e1e7f64cc398e50125fafa6f3621bd2762bb0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.67.0/forge_linux_arm64.tar.gz"
      sha256 "bd0be078ce60839040977dff952ec6d591cc61a815c773b7ec93f5caa50dd9fc"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.67.0/forge_linux_amd64.tar.gz"
      sha256 "1f3042c58a55029adb9c734d46d73449cf0419576b6eac961e646075965abd9f"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
