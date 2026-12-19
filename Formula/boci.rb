class Boci < Formula
  desc "Fast Bun drop-in replacement for the OCI CLI"
  homepage "https://github.com/neves/boci"
  version "0.0.3"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/neves/boci/releases/download/v0.0.3/boci-darwin-arm64"
      sha256 "89e4ff47be7998d3a43b78898cc33ca3765f0baeb4c0c123183e14ad63a0e235"

      def install
        bin.install "boci-darwin-arm64" => "boci"
      end
    end

    on_intel do
      url "https://github.com/neves/boci/releases/download/v0.0.3/boci-darwin-x64"
      sha256 "adac367acbaaf26a9fb0f62be03950a87f8b13a89e5f634eb8ce4813e55da058"

      def install
        bin.install "boci-darwin-x64" => "boci"
      end
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neves/boci/releases/download/v0.0.3/boci-linux-arm64"
      sha256 "635c8228183d3371d886ee11d8e4026c33b832d64cb59b5458abfee0357689fe"

      def install
        bin.install "boci-linux-arm64" => "boci"
      end
    end

    on_intel do
      url "https://github.com/neves/boci/releases/download/v0.0.3/boci-linux-x64"
      sha256 "e5bd3349eadd32fc86602033afcc56b907e1d3b140ed2c879904663c93714696"

      def install
        bin.install "boci-linux-x64" => "boci"
      end
    end
  end

  test do
    system bin/"boci", "--version"
  end
end
