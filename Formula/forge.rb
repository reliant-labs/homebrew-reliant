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
      url "https://github.com/reliant-labs/forge/releases/download/v1.66.0/forge_darwin_arm64.tar.gz"
      sha256 "5f2c5a7323486b51f9924664c34245ee29e23fefcc490f303972f3acb17ce773"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.66.0/forge_darwin_amd64.tar.gz"
      sha256 "195b9d42f64882ea0c6f1512da8b9dcc675653ac13937926251ae19cbb88e2d7"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.66.0/forge_linux_arm64.tar.gz"
      sha256 "4a880a05ca49067167793899562554cef4ee465a36484b5bd342ddc6452c557a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.66.0/forge_linux_amd64.tar.gz"
      sha256 "fd3c31fb41b48f5e134bc488b9a276b072e0d8e6e814b723e57e78f39e1fb9fc"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
