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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.1/forge_darwin_arm64.tar.gz"
      sha256 "9a362fc65efc739a985f0818ddb8d6711ed170537c4128492572d7a07581da97"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.1/forge_darwin_amd64.tar.gz"
      sha256 "d2fd14285ab9f635683daacbb5109faac94ba59fd858bf8d5d5bb412fa7376d8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.1/forge_linux_arm64.tar.gz"
      sha256 "1f49a7de88cc94449b31de9109a41d4acd897a101c54855aec0a64d7e60967a0"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.1/forge_linux_amd64.tar.gz"
      sha256 "bd489af494b16b8b1e7553ce3a4796f6bb9c93781d8d520a36d1e6f694214153"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
