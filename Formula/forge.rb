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
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.0/forge_darwin_arm64.tar.gz"
      sha256 "1ed133a3d1023ba4520d2a613c75865c5fa1fafac08c2805f71d4da7295628ab"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.0/forge_darwin_amd64.tar.gz"
      sha256 "bfa3fb11a7716d4187d6b4039112c27d7b850992ca6061492c2c380d995b616a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.0/forge_linux_arm64.tar.gz"
      sha256 "42a67705ed8779b98f73bff4696193e160ed868ff0f0fb51651844f73d62a9c2"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.18.0/forge_linux_amd64.tar.gz"
      sha256 "3a1c970ee957804b81ad4e0fe2aaa428de42c111d782f743f0ef3e5c70b2da94"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
