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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.5/forge_darwin_arm64.tar.gz"
      sha256 "35af7c6ee076dbce202d706aafe5b265c94c8e29f50c65e5896a48a7f6ed27e6"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.5/forge_darwin_amd64.tar.gz"
      sha256 "1befac98d81fe0999cea1612ef52b3738586ed8b360cac00fb7d5781214e919d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.5/forge_linux_arm64.tar.gz"
      sha256 "9f2558d68fed3d5062a858243329f3787cdeea3b6c53708ecae4bad191440113"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.5/forge_linux_amd64.tar.gz"
      sha256 "e48135b4219d2fb3026b725dd873c149f9e05cac6cc3cae94b88411b4380bb1d"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
