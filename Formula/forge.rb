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
      url "https://github.com/reliant-labs/forge/releases/download/v1.48.0/forge_darwin_arm64.tar.gz"
      sha256 "9957a07f6004c7128122b2ce2f7dc5eab7c90f34b12fb072c14fe8cb57edba75"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.48.0/forge_darwin_amd64.tar.gz"
      sha256 "5f1fca8add7a8871456c115fa55efe882a0e63e4d6057e5564f7dcee40385b40"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.48.0/forge_linux_arm64.tar.gz"
      sha256 "a4c77bade46ee84923a0055667a0217b3169747b83743ebafb6cf99a12bfa3a5"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.48.0/forge_linux_amd64.tar.gz"
      sha256 "68547678ed36096dede99ef5bc88621e97e5e999912061b56bbae8ca79b1cf36"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
