class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.0.2"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.2/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "f4ecc7a5d6ae39a3058f8f4adbf1fe163edd600d6c8413232be6111578a30922"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.2/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "a93b188adafc415af072af017cc173bec45fe00df47df889ac4d7b9a7a05b83f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.2/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "2df07bade73d5ae9d2915d582e2f0a74023398d4056aeda1a60382d1803a58b2"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.2/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "08fec5486810ad2d7f6e7af17479fac5981c66fec8e9f6d31477eccf88db8b83"
    end
  end

  def install
    bin.install "caravan"
    system bin/"caravan", "generate", "man", man
  end

  test do
    assert_match "caravan #{version}", shell_output("#{bin}/caravan --version")
  end
end
