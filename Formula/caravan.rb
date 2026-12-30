class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.0.3"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.3/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "611a015b34d7601b0f62de2c97f1c143aa2205d87f20bca70399ff7d367e27c7"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.3/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "6d3fa0be6888d3cd55d89ad7075010720b00b4c0cd504b7053be4001764795c8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.3/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "1b771a1837c7da98c1f2c9ba5d48ecd9c6cbfbf28f7567c85ce0a2a40c42a82d"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.3/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "beecf5bfe78dc0cb16ecc299f00199de6aec5b554b335ec5d4d246b8d516fd1b"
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
