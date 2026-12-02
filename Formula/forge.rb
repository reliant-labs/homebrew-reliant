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
      url "https://github.com/reliant-labs/forge/releases/download/v1.24.0/forge_darwin_arm64.tar.gz"
      sha256 "3c6b1e7827a19809666dbe4bfc303edb81678dc0bd1a6d98f1c2feed112b56f1"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.24.0/forge_darwin_amd64.tar.gz"
      sha256 "07ce99f077a94d4fa071fe7f20b34f9d5ed19a20b341850dc6b1fed7e2a771a2"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.24.0/forge_linux_arm64.tar.gz"
      sha256 "0ce0b363ebe7f68b8151347a09f420723d6c53fef7cb65680832b8ef64494e9e"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.24.0/forge_linux_amd64.tar.gz"
      sha256 "f8c61dead9620666abc8ed979e47cb059f3d31d9db2c865dd50488f79c837ce5"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
