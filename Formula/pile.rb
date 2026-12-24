# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.14/pile-0.2.14-darwin-arm64.tar.gz"
      sha256 "56184654cd388aea9025faa618631026060df930d18f83fc6e47f9939a44a632"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.14/pile-0.2.14-darwin-amd64.tar.gz"
      sha256 "f39ec7945b5d6a593d9b85de2df477b38ab41e4b860991a400782b692933d479"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.14/pile-0.2.14-linux-arm64.tar.gz"
      sha256 "d06fb3d3151fcee37e2b7e17892cdbff0b3ac836c353e14ae6c58098cb73d31b"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.14/pile-0.2.14-linux-amd64.tar.gz"
      sha256 "080cc43e7b48d4065120397229500fcc8445b79eb4bdb37ac9e70fbe50745b36"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
