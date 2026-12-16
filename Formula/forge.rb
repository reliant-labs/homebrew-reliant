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
      url "https://github.com/reliant-labs/forge/releases/download/v1.36.0/forge_darwin_arm64.tar.gz"
      sha256 "6477a7ed7f5789307d5e9860aa550ac8f156a796047a49080d885616f1fe8c01"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.36.0/forge_darwin_amd64.tar.gz"
      sha256 "eb31b29682f5a6de9267e4ec9ed827327eb4dd7a155ea7434776248acb7e882f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.36.0/forge_linux_arm64.tar.gz"
      sha256 "a1ba58f91ecb03922b29635d07eb0a3e62e8f750ae9bf7561c5700474a97e65a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.36.0/forge_linux_amd64.tar.gz"
      sha256 "772e579070dd13f3e1f03d3151ca0cb3c3f02b4ec18893d36bbb9f4868b71383"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
