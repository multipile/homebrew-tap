# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.21/pile-0.1.21-darwin-arm64.tar.gz"
      sha256 "284747495cd6d818f61888e4ac6b844e2708956ce0472d28ee172ec76b4b1055"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.21/pile-0.1.21-darwin-amd64.tar.gz"
      sha256 "9a3bad0de398f868bb7de1630918c3d3af3410cc3edcb897fe2f3b897aa4584d"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.21/pile-0.1.21-linux-arm64.tar.gz"
      sha256 "ee348fdf90ef380797ebc288ec3f4639b1fe255c562d9debddcc77d7ad76c85e"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.21/pile-0.1.21-linux-amd64.tar.gz"
      sha256 "fcf12a3a31d5e6e604a7f30f240fd9c4faf87ec5cab536506d76ce9016be0ae2"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
