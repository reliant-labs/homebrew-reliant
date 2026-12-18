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
      url "https://github.com/reliant-labs/forge/releases/download/v1.38.0/forge_darwin_arm64.tar.gz"
      sha256 "7effbd044ee87b94b465ac80cc7035fcba5ba26f88248075ab8a6cced1cf505d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.38.0/forge_darwin_amd64.tar.gz"
      sha256 "ddc6093189438f1f40f40cf4ea6d8ea459eb6454797553aadf75fe46fc887274"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.38.0/forge_linux_arm64.tar.gz"
      sha256 "4a5b544210f4a7485d24aa4478bca953c64fc03b0a98f8535de6130589566670"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.38.0/forge_linux_amd64.tar.gz"
      sha256 "988cf76b716e740f1344d828a6cb2efe734473274de6734188cba3e081022856"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
