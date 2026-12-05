# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.2/pile-0.2.2-darwin-arm64.tar.gz"
      sha256 "c31527ae3a04b327f28745d44bd7bbaa0eababf7f8e68a2c103fd66d4fa6a161"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.2/pile-0.2.2-darwin-amd64.tar.gz"
      sha256 "fcf948697718315be608729b9208b47a960ef2972fd26a011d6208f32e446be4"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.2/pile-0.2.2-linux-arm64.tar.gz"
      sha256 "ca029fd5e5f306b568ecab1ffd312a67b265871e4ee047efd5472e866a99325a"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.2/pile-0.2.2-linux-amd64.tar.gz"
      sha256 "e29dcbb2960c045e59c9972ebab77630611e97bc9c2c2f3aa43389f263df666e"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
