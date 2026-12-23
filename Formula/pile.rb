# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.11/pile-0.2.11-darwin-arm64.tar.gz"
      sha256 "ea9c6579e0fb0472f2117d08a4be11a18be108825bcd687a6e25d961f177f5d2"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.11/pile-0.2.11-darwin-amd64.tar.gz"
      sha256 "9a5592563df0cbe94c7b4f9a34bc697682ac4d011a7984a081ce2c829336a94c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.11/pile-0.2.11-linux-arm64.tar.gz"
      sha256 "ec35e7c784594f45652a5a27411d75be01df7a5484fc6d0c87295e208fc86ce3"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.11/pile-0.2.11-linux-amd64.tar.gz"
      sha256 "c2190f21c5d47a79ded8fff6eb2fda61270a5ed2dcc12c44ac16b7aea0a187ef"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
