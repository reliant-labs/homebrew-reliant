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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.1/forge_darwin_arm64.tar.gz"
      sha256 "19a0234cf1bcd81e91678c21e1f015ff42ee0373be2ea2c6d6625ea317399c5b"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.1/forge_darwin_amd64.tar.gz"
      sha256 "0a39388ffbb70a284fce30ed76b07ed89d5a1bd1bca4acd2c24238d81f74d7f9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.1/forge_linux_arm64.tar.gz"
      sha256 "39f3542cbb7f6635d566d6cc2d1d019f4f1619c216f2904283a882a3ee573281"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.1/forge_linux_amd64.tar.gz"
      sha256 "f9dee1d73c24190fe24d4e0f94a8bf194ba261db68fe263f83cb94fc7f1f368a"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
