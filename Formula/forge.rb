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
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.2/forge_darwin_arm64.tar.gz"
      sha256 "fa52dff6463c82d0e6b3cb6627d42158bf33473ba1e15ee748943a9e4902a52a"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.2/forge_darwin_amd64.tar.gz"
      sha256 "3d4cc1cc6a5790b909388e94cce73c72f219186c9f4d239142b141a04cf9e0af"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.2/forge_linux_arm64.tar.gz"
      sha256 "211074afd33dd5c0b361e144ad12bad26ebe32dc7eef19b1fd2366b0b9644d58"
    end
    on_intel do
      url "https://github.com/reliant-labs/forge/releases/download/v1.31.2/forge_linux_amd64.tar.gz"
      sha256 "cc40bd4e2f6ecd4e9b07f45d8b0fce7586e20f4729297e0217b24359c5e358cd"
    end
  end

  def install
    bin.install "forge"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/forge version")
  end
end
