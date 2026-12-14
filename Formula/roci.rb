class Roci < Formula
  desc "Standalone Rust CLI for Oracle Cloud Infrastructure"
  homepage "https://github.com/neves/roci"
  version "0.0.1"

  on_macos do
    on_arm do
      url "https://github.com/neves/roci/releases/download/v0.0.1/roci-darwin-arm64.tar.gz"
      sha256 "86d1db02d26d652aaf1218a541c85c5921df5b7d98e6c02080012dcce79a19d8"
    end
    on_intel do
      url "https://github.com/neves/roci/releases/download/v0.0.1/roci-darwin-x64.tar.gz"
      sha256 "0d74f3edde637830eb7bdd0d74021e532d385cbc60f5f19c503c2cf6087a9434"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/neves/roci/releases/download/v0.0.1/roci-linux-arm64.tar.gz"
      sha256 "1d025dcaacd313de10e1528d53647c71689ddedf5a6b0615bf8f745646a8d77c"
    end
    on_intel do
      url "https://github.com/neves/roci/releases/download/v0.0.1/roci-linux-x64.tar.gz"
      sha256 "a093f84e0af2326db3f4b8dc6aa1f6edc7b6cdb03eda3ecf6ef24ad5e99ea128"
    end
  end

  def install
    bin.install "roci"
    pkgshare.install "data/NOTICE"
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/roci --version").strip
  end
end
