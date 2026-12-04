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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.12/forge_darwin_arm64.tar.gz"
      sha256 "41ab83b3e32a9373eba96c505d08b0db6efed005a552518e7cc16ca91e3c92a6"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.12/forge_darwin_amd64.tar.gz"
      sha256 "9dca65d98cf5da555796ad335d1f2db743e1ae2b5a5b7d40116908f86596b9cf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.12/forge_linux_arm64.tar.gz"
      sha256 "c50e35350516e5a6cdfaee5a4509632f3be876ddf723871c0a2ffb6a1deb6a54"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.12/forge_linux_amd64.tar.gz"
      sha256 "e76a7398f2027ccb5525a6d38b05115827a263b6481e9a85ea4ccfe011c4feba"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
