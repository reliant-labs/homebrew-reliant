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
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.4/forge_darwin_arm64.tar.gz"
      sha256 "9d4a4737e973a606f4dd5b387a3f765d5676d6fec442872087abb02bc7248701"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.4/forge_darwin_amd64.tar.gz"
      sha256 "45c1df18ebda109bd9d604420224c0ce9542734126508d739eeee5af8e147a62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.4/forge_linux_arm64.tar.gz"
      sha256 "f2f010414f81d5f88a87af62d9fa382c69fd40ecb59adf0d79400312f693017d"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.46.4/forge_linux_amd64.tar.gz"
      sha256 "ea6447814a2650132b3df22cad57d6eaaf960f597fe44dcc78fb3d1e8d51b5a4"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
