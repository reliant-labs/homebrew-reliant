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
      url "https://github.com/reliant-labs/forge/releases/download/v1.49.0/forge_darwin_arm64.tar.gz"
      sha256 "254d20dbb5c27b1627af47fba19b9a808dc28644fa351185466d19d4891dc469"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.49.0/forge_darwin_amd64.tar.gz"
      sha256 "69b957e3945522f3bdfddacd3c3bcb3db0351a8186ef7d096c7c6f86a4674787"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.49.0/forge_linux_arm64.tar.gz"
      sha256 "4c9c46db0ebe37d82937001e0b3247edd94972c47ee9d9d481555c485e5aa713"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.49.0/forge_linux_amd64.tar.gz"
      sha256 "986a53a8f326b66eba1f207559d2702ad10b98c347309b6209e1887fc2ac8204"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
