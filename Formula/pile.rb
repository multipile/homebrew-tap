# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.7/pile-0.2.7-darwin-arm64.tar.gz"
      sha256 "b29c72fd4873bed5d39f60a316ff943012ee90270015e5f518d9f46d4f929f64"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.7/pile-0.2.7-darwin-amd64.tar.gz"
      sha256 "9e3a06e0d253a156dda9b70f3c9299f668665992aeceba1ddcc12cbba3613efd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.7/pile-0.2.7-linux-arm64.tar.gz"
      sha256 "8557f016aa3df433b6797064c4693983d9b591b3226c724e4763e9e6b012339c"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.7/pile-0.2.7-linux-amd64.tar.gz"
      sha256 "f6bf0f407f67a41ed968d3898b1bd017b25b14f1d17a4633011a24104ff80cd6"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
