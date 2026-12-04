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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.7/forge_darwin_arm64.tar.gz"
      sha256 "f11bbee1e3065c02c59db473bc79074d906d1869e4f8750a3435e098e74e26a6"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.7/forge_darwin_amd64.tar.gz"
      sha256 "2e430a8253fe4e73462025e8141be208c9cb46508cc7934778906aa2af2e241b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.7/forge_linux_arm64.tar.gz"
      sha256 "6a725d81a7fe99c0cb4955d3a22028bf115825c18a4271dd52e0a21caf5a1298"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.7/forge_linux_amd64.tar.gz"
      sha256 "c5f75c171466bcecb7fbb0fcba7889b631041db8122965a3525900f58dedf2ce"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
