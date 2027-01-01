class Caravan < Formula
  desc "Fast installer for Perl modules, with cpanm, cpm, Carton and Carmel built in"
  homepage "https://caravan.cpanmin.us"
  version "1.1.1"
  license any_of: ["MIT", "Apache-2.0"]

  on_macos do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.1/caravan-aarch64-apple-darwin.tar.gz"
      sha256 "0fcf3dfa5e4ad7131cf4d467c34f80b350fb1203c2ae3f717c6b7eab64b29817"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.1/caravan-x86_64-apple-darwin.tar.gz"
      sha256 "5660f76cfdd494998db5c2c6421fba7914a5108b5a19c3ba8e0ea08d405011e3"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.1/caravan-aarch64-unknown-linux-musl.tar.gz"
      sha256 "5e183750717d73d6dc850c173a780992c78070915425eed74001bf580749727b"
    end
    on_intel do
      url "https://github.com/miyagawa/caravan/releases/download/v1.1.1/caravan-x86_64-unknown-linux-musl.tar.gz"
      sha256 "25a2e34bf1c3bc6d976ea605fff6e0cd5b93ba414eb08ea85f08b49dab12f52e"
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
