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
      url "https://github.com/reliant-labs/forge/releases/download/v1.32.0/forge_darwin_arm64.tar.gz"
      sha256 "0f043936863472f9f44acae43425b2965fd706944605b29b6f0886632676b2cb"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.32.0/forge_darwin_amd64.tar.gz"
      sha256 "b92c52e3a6ed1091df862765e24d91c906c288bade8d5125dc2921d572dc31e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.32.0/forge_linux_arm64.tar.gz"
      sha256 "7c36af51924910adf47deb87b02954e99b855dcce9a91315d931c4557a50b058"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.32.0/forge_linux_amd64.tar.gz"
      sha256 "69bade2db9adf98b8f682049d0b74cf82634783cf59356eef22ec74ba4bcbd78"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
