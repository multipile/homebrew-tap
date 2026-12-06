# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.4/pile-0.2.4-darwin-arm64.tar.gz"
      sha256 "fc307f23603941a2737d9e32a99533c010e0da9fe429092baffb6f4ea680da71"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.4/pile-0.2.4-darwin-amd64.tar.gz"
      sha256 "cb9de02ef325e774962f028a018be1c8c84f85f77e9edb377758d91c47360baf"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.4/pile-0.2.4-linux-arm64.tar.gz"
      sha256 "b814e42d4fbef6e01b5ffdf3d8c634dc85ffb6d36ddf863aa43c1ee702fb128c"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.4/pile-0.2.4-linux-amd64.tar.gz"
      sha256 "73ae0b06aa848361a7ab772057d5c970bcf0db1bf8632dd14f3172a470441e74"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
