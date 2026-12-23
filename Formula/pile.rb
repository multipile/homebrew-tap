# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.10/pile-0.2.10-darwin-arm64.tar.gz"
      sha256 "c843e4ff7267aebcea0a6477d271319a0da40ffac7f9f1596cb7d31d3d3aaea4"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.10/pile-0.2.10-darwin-amd64.tar.gz"
      sha256 "032f11cc662a5272d4003a8413710e417c8b02b724b0304639d12f670d936b9b"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.10/pile-0.2.10-linux-arm64.tar.gz"
      sha256 "caf93381f77e4f62f5b5c02c27fb8b4c1e18bfbf8b6ebe4dab00ef685215a240"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.10/pile-0.2.10-linux-amd64.tar.gz"
      sha256 "406874916b1f171b97f06211b5a76d5adc19e073456728e1a105b12d0205bec7"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
