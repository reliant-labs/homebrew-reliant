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
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.0/forge_darwin_arm64.tar.gz"
      sha256 "5e1fe277918ebed173b7fffa969ba38ed1b9e7816cdbc7e9d4e86c061cd3888d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.0/forge_darwin_amd64.tar.gz"
      sha256 "57c036420493175ea4911d1349ebf429ae033dfc46850cfa0cf3801f313e2f5d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.0/forge_linux_arm64.tar.gz"
      sha256 "57a31bfb1a7b1774bbc420319e68110b2109d6b9afe7023266b7365f64209235"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.42.0/forge_linux_amd64.tar.gz"
      sha256 "a77e14ec86869005b44975e0df4d81110d587db1398fc2cc2950d1e6a8004835"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
