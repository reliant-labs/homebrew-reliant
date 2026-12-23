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
      url "https://github.com/reliant-labs/forge/releases/download/v1.51.0/forge_darwin_arm64.tar.gz"
      sha256 "0cdeebe3526314534367ed079c67d3a78285e801a138bf4faa170b2f3f0b4915"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.51.0/forge_darwin_amd64.tar.gz"
      sha256 "964648969b6f04e76d16f60f80115e9f50bc5101232fd6ece9f911847d547535"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.51.0/forge_linux_arm64.tar.gz"
      sha256 "d05f0a9aabb6efab20c840161fa56e653ef3237ad0f3da15763274aaa8ba4908"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.51.0/forge_linux_amd64.tar.gz"
      sha256 "6033b2f49c56a57ebfd8484c087bf586022db607ff37546b57afa501d7118b80"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
