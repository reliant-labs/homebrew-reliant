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
      url "https://github.com/reliant-labs/forge/releases/download/v1.69.0/forge_darwin_arm64.tar.gz"
      sha256 "91c50a7d7edc3bc56072f926c94ae75142d21d700300373f0bf46a87fe1257fb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.69.0/forge_darwin_amd64.tar.gz"
      sha256 "24613958fa5668f2dc4067b822907cb622001fa1edc4c9d2fb02a7163bec3a43"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.69.0/forge_linux_arm64.tar.gz"
      sha256 "b29fd730627863ba67d1c6bc16b17ac9f2137773d5dd6e819783f842e3d0533b"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.69.0/forge_linux_amd64.tar.gz"
      sha256 "4d4cc037f4aaaf509503c45928cd86f9afee5f8b281d7437f511e1ba0204fddc"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
