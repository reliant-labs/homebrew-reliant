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
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.0/forge_darwin_arm64.tar.gz"
      sha256 "2e09aa3977ae5c331b78fa9694cd1fc228da6ca5556b44505c224551a62b2803"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.0/forge_darwin_amd64.tar.gz"
      sha256 "ddfe58ffc46ed1958211c4bab9860a0e5e498648e4c3f86bb5137a6b5eb37a4a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.0/forge_linux_arm64.tar.gz"
      sha256 "52f9a50c94bb5189c1af77ed3b5613bc20284c5f00ea9ae69a1a04d09c5c2787"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.0/forge_linux_amd64.tar.gz"
      sha256 "57d75c05b81344ea6b6bd49160ef68f8bda9da6c6fcb39ef472a9df8bd61af20"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
