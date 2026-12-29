class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.0.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.1/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "caf27e11f9e6fddf9868bee639e391c89955ed236c8eecbb6af801171275576b"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.1/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "d6d4b77e8e8f44f228c99f978e663b0401c3903598a69deb8ca90f116b7d03ac"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.1/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "14bfdd5464379567027b331839fe4d05d83081e7e6aee627f4f4681a2abb1357"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.1/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "65696887529a778b8fbb39afc0acc432989a4ebabdffa7865149c75c06d80e9e"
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
