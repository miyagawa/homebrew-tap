class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.1.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.0/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "6f99169e7649fe677e73c88938fcdda24fe36f9506fafaba5b7e606c413f4033"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.0/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "5185db7ea0f938165a483c9f68b6886d82b90929ed9cc3ef18070fdb394ecdf8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.0/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "a1d737871b5258cbfbe7e61217f3342508f60727b3593c61914af5f765506d33"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.0/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "9c9f82316605ea43b29b767de4452cc42379679ad9f25c9eb1df29dd2d48b735"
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
