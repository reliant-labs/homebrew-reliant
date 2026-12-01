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
      url "https://github.com/reliant-labs/forge/releases/download/v1.20.0/forge_darwin_arm64.tar.gz"
      sha256 "75a638e3e550a7dd62a5a1dcfafcf1797152a65825d66161923c7f3411438eaf"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.20.0/forge_darwin_amd64.tar.gz"
      sha256 "d195d4003ebb61f4d103b41793244738285b70f4d991767136db9ff1b6d4a2a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.20.0/forge_linux_arm64.tar.gz"
      sha256 "a5c2ac0b4ed9d29b863d8ac43c637a14bd9bca9f8e61c1b91a95cdae52de575e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.20.0/forge_linux_amd64.tar.gz"
      sha256 "e035f2ff714005a8ce4d2093967d5fa6045f2f796b177cf61f7bf6b8275afa15"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
