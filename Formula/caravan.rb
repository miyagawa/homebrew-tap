class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.0.0"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.0/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "888fa96cb0b3fe64418ac4ea26fa372b944a532dd6041294ef2141b757fb0647"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.0/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "511c4f7bfd262040fcc719d6bb9a744d29c2ffa1d2d742ccc2fe916d1bd01e2b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.0/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "94dba8059f0d93c5598c977deef126d11214ad331ee5cdebc265641cbfb988a9"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.0.0/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "3d4f7857aeff49a948ae9c5687bb973c5b3e0bb8a38ca3dcea7bb0cfd010947f"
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
