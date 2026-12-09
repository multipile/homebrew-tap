# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.8/pile-0.2.8-darwin-arm64.tar.gz"
      sha256 "6353ab6784d63a851a4aeeae34d23b462f57870b321202945be7ca8adddeb1a2"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.8/pile-0.2.8-darwin-amd64.tar.gz"
      sha256 "04764b5ff5c0d80b2c0923c1b176b857a6331f9fdfa5c810d30255aeca63eb62"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.8/pile-0.2.8-linux-arm64.tar.gz"
      sha256 "1f93b6043acc56b05036b45d9338e47ea1e77dfdff7b25cbc77b469e42b2b937"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.8/pile-0.2.8-linux-amd64.tar.gz"
      sha256 "9c5491fa19f2c9a21989c5d69cbae63c9817cb537d1780a9ae43f986ab6ba34b"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
