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
      url "https://github.com/reliant-labs/forge/releases/download/v1.28.0/forge_darwin_arm64.tar.gz"
      sha256 "1e2339f1c2cbbb753a472098e6d74f3ea3a394b03937ebbab6698caa8aade4cd"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.28.0/forge_darwin_amd64.tar.gz"
      sha256 "f1a4e58151896c6a4cef68ee3f8118b94556915dca82697836edaf2981054c3b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.28.0/forge_linux_arm64.tar.gz"
      sha256 "b3fd684981d8a5961c3e015c5da96493e7b953cb8437a245b2e695f65191b6a7"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.28.0/forge_linux_amd64.tar.gz"
      sha256 "e3b874c1a92cd62e54779cf672b504c839609d83541966fd2a6f57d0a61aef18"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
