# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.3/pile-0.2.3-darwin-arm64.tar.gz"
      sha256 "45e8b277f0dd638d747d6370139c6509db623466f59124bbfaa3bb9e3c35032a"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.3/pile-0.2.3-darwin-amd64.tar.gz"
      sha256 "2db452597bb481659c3275b42a034262931f34c4ca3de526154e9f2bb287b6a0"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.3/pile-0.2.3-linux-arm64.tar.gz"
      sha256 "ce6a8463b91ae5e10a54441b38a91815901b79a41f3cd72d6f75ae7d4b7e4c66"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.3/pile-0.2.3-linux-amd64.tar.gz"
      sha256 "38a0a6f51d3e5b15f3236e03500d2f3d786e1b498872555f9c6db5067b273a70"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
