# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.16/pile-0.2.16-darwin-arm64.tar.gz"
      sha256 "bd02ee93cda86e79ca7c8f07d201588bb2c37f450dfdc97b16e758507577bdda"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.16/pile-0.2.16-darwin-amd64.tar.gz"
      sha256 "5307e09a78fdad2dc2ca3b6514d3c1d031d37091886a5321eec3f4c6da655299"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.16/pile-0.2.16-linux-arm64.tar.gz"
      sha256 "2393c0406bfeb543d3b02e6a1c28fb8ac159ff380b9da4a5c710a7a9834e00b2"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.16/pile-0.2.16-linux-amd64.tar.gz"
      sha256 "5c84717cb7f25b61e63a0cd51f26a0577f43b4b8665e1d1b75519b193a8a6744"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
