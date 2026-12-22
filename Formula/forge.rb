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
      url "https://github.com/reliant-labs/forge/releases/download/v1.50.0/forge_darwin_arm64.tar.gz"
      sha256 "418ee3bcebcc842e114c8c07738e0e76040a87f93fb41ada2877c6c5590f2764"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.50.0/forge_darwin_amd64.tar.gz"
      sha256 "23aaa06890bd0318e1b9dcb7db3482f879cce2a195d78f45ac81e7fa996b460a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.50.0/forge_linux_arm64.tar.gz"
      sha256 "f24ad879b5fab36b1d6b6f1d18257cebafb39442b577489c8c1dd951c03b7f77"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.50.0/forge_linux_amd64.tar.gz"
      sha256 "f330e505358d1ba90573b5d581d38525a3c9a4a7d29126bd44f543eb2efcbad9"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
