# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.5/pile-0.2.5-darwin-arm64.tar.gz"
      sha256 "99bf0803b4f8a1d60407dd8caf6fef5ef202c490b9473485775f74ae461353aa"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.5/pile-0.2.5-darwin-amd64.tar.gz"
      sha256 "920a910ea55f7cc929f56ff4d01dbd3a4a3facfc0ba0162608915bc41ed11661"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.5/pile-0.2.5-linux-arm64.tar.gz"
      sha256 "7c1f08e1b6f332c1141530e122b778f277bd56e08b8bf17050fbbe1b6e78cbdd"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.5/pile-0.2.5-linux-amd64.tar.gz"
      sha256 "0c4f57efb304a823b3d0191ad4a5d5df074b0416588c89c0da2c2e28db5f82cc"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
