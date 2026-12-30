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
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.4/forge_darwin_arm64.tar.gz"
      sha256 "46eddff17f4322461376c71e7a95514d59025e2640cfa081854d1f5f1069758d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.4/forge_darwin_amd64.tar.gz"
      sha256 "bc11f50421b9e0aae16ae5f45471a5091b1abcddd77dbdeed6d2c2267ebe1b0c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.4/forge_linux_arm64.tar.gz"
      sha256 "35e330e9a19c3f21732959505d33c8f9dd53328225eb1c9cb73259b7ad019ff3"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.61.4/forge_linux_amd64.tar.gz"
      sha256 "92d9985475361014a478a4ccad191ebd7590c8d59efec8c5d14cd4543a247dd7"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
