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
      url "https://github.com/reliant-labs/forge/releases/download/v1.56.0/forge_darwin_arm64.tar.gz"
      sha256 "d45053bd40b197ba7e8a95877f8b2974804ab80ba5ed3745f1c0a8d0b9d36fad"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.56.0/forge_darwin_amd64.tar.gz"
      sha256 "8dd6858f11ee088d8fc4b944961f91670ac2891fa9dc43b25af9002df1477e37"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.56.0/forge_linux_arm64.tar.gz"
      sha256 "4b68e6f44d1c59e700f6908c8db444af4ce8d39cbfd3c884a77a10dc04f149bc"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.56.0/forge_linux_amd64.tar.gz"
      sha256 "f92ec86c74ace6cc4a9dc69a2dd3e1809acf9a951b3f21d9f957c392216a32f2"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
