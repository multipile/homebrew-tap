# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.9/pile-0.2.9-darwin-arm64.tar.gz"
      sha256 "c4f18a18d539789bb2f81180abb554d6e2a659e42f8caf91327794d4530070b6"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.9/pile-0.2.9-darwin-amd64.tar.gz"
      sha256 "abe659762e0677a34cbc587767eee30ce178db7c195a48f503a20f84a7c3b437"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.9/pile-0.2.9-linux-arm64.tar.gz"
      sha256 "015ae590ed7c2cdb3804516295c22d1442674c53a5e86e134a51856686239067"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.9/pile-0.2.9-linux-amd64.tar.gz"
      sha256 "84949689664166778665b81014fba4e2b8224a62bed8ca23bce31ced7433ec3f"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
