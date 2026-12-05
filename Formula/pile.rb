# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.1/pile-0.2.1-darwin-arm64.tar.gz"
      sha256 "0d51535ab3e5f01e44332bcd6a450f95dc11a2d9ec695e4d1cba2c572756111b"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.1/pile-0.2.1-darwin-amd64.tar.gz"
      sha256 "f8ae0a3bce142c9ebdc06646820ef39b58e1c867edd090ab025f80c2b70fd75a"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.1/pile-0.2.1-linux-arm64.tar.gz"
      sha256 "50df1a13fdeda32e0ca71bae7040b1968c0f969f8acfc0938483fc0c8c914026"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.1/pile-0.2.1-linux-amd64.tar.gz"
      sha256 "f86337e01836f399d9fb14267e83f25c25aba04e4c23c8dbf2ac22ac5b4218f9"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
