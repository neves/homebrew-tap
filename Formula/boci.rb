class Boci < Formula
  desc "Fast Bun drop-in replacement for the OCI CLI"
  homepage "https://github.com/neves/boci"
  version "0.0.4"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/neves/boci/releases/download/v0.0.4/boci-darwin-arm64"
      sha256 "b6fc499a5e8f50d487bdd0234659c03568bd43c664182bb875dae13e7e39f3df"

      def install
        bin.install "boci-darwin-arm64" => "boci"
      end
    end

    on_intel do
      url "https://github.com/neves/boci/releases/download/v0.0.4/boci-darwin-x64"
      sha256 "1f35404ed1b9a91a6b25dd33a121465d352ec11c625116895bccd58a52a72acd"

      def install
        bin.install "boci-darwin-x64" => "boci"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neves/boci/releases/download/v0.0.4/boci-linux-arm64"
      sha256 "39abf2c44320002c8ca32e3a7a7dd38539d3cae39dced691001291411df19706"

      def install
        bin.install "boci-linux-arm64" => "boci"
      end
    end

    on_intel do
      url "https://github.com/neves/boci/releases/download/v0.0.4/boci-linux-x64"
      sha256 "96e1553e40a802b38fdaeba6a0e100a117f7e43b84e2073014f1e90a302b60ac"

      def install
        bin.install "boci-linux-x64" => "boci"
      end
    end
  end

  test do
    system bin/"boci", "--version"
  end
end
