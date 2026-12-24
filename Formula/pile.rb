# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.13/pile-0.2.13-darwin-arm64.tar.gz"
      sha256 "cc0394d7a34dc84cc6c3ad4bd05951019459321a428d8015d71b764a4aa18f4f"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.13/pile-0.2.13-darwin-amd64.tar.gz"
      sha256 "fd89169b3da9572efc249c449dd330ca0c72a00c641e293dbada61624f321ec9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.13/pile-0.2.13-linux-arm64.tar.gz"
      sha256 "5287fa92b6ad7f1df54a2c5f8a642f0878baa468e61bbafd41a9458a0d21794f"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.13/pile-0.2.13-linux-amd64.tar.gz"
      sha256 "9113c870a367ddc9433c5e819c41a7d809b91312ff2b08fba6e0b7669d786b0f"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
