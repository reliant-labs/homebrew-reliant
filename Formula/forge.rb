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
      url "https://github.com/reliant-labs/forge/releases/download/v1.44.0/forge_darwin_arm64.tar.gz"
      sha256 "b58ce3da7d11f59b4e9d835c49b8485cfe99568521a7d13f73a1ce353c289154"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.44.0/forge_darwin_amd64.tar.gz"
      sha256 "620462b48d01add7ad291501fb2689d5f5eb6be2160639944316c3d04bd70021"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.44.0/forge_linux_arm64.tar.gz"
      sha256 "815e27044730dc5cb5ab23208973b0004511e2ac24f827bf764b38d77576d105"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.44.0/forge_linux_amd64.tar.gz"
      sha256 "b11091d2bd263d3c850c622b0b3db385c757da2cad8bfc541285ab57f940ea23"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
