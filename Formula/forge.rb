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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.2/forge_darwin_arm64.tar.gz"
      sha256 "738981ab19d26605cb057ddeeecf79e4818282e29b790ede2dc358f358eecb5c"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.2/forge_darwin_amd64.tar.gz"
      sha256 "3c9d73309d02025252a088b2b8e0d4475d508c10047387d5dc410830298b6118"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.2/forge_linux_arm64.tar.gz"
      sha256 "b945daa3a501e6740883eaaaaf3205ff99c0995f4388a79a15bba7911b8bc53d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.2/forge_linux_amd64.tar.gz"
      sha256 "c566d8cbc7728089f9b62f87d30a7c58e61d2c50aa3adddb9f1d7c85545ef7a4"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
