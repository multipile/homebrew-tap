# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.6/pile-0.2.6-darwin-arm64.tar.gz"
      sha256 "3e92831fb9af886a94786ac4a0a640b6d56a20f613338668860a2533258ba7a0"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.6/pile-0.2.6-darwin-amd64.tar.gz"
      sha256 "684efcf5a1b3c25d13ccfaf152c1c0be45cd9c647729bf1c272b38865e4a1368"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.6/pile-0.2.6-linux-arm64.tar.gz"
      sha256 "67dfbd2853b672c54f0d89a0e46a4da421cbe37e80ff573e49340749333212fc"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.6/pile-0.2.6-linux-amd64.tar.gz"
      sha256 "43a4cf01609b7cf9fd550079dd91cdf93cd2931df30cf40224545b3fe7a88eed"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
