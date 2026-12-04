# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.22/pile-0.1.22-darwin-arm64.tar.gz"
      sha256 "ffe0bc7ee7e7017db5d0f6731655c6fbf3b7a26f502314c586781efc488414d9"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.22/pile-0.1.22-darwin-amd64.tar.gz"
      sha256 "f6a806ced2f17cb773e04409099962496de6c98b1c9a04ff2bf4622f8ee3cb98"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.22/pile-0.1.22-linux-arm64.tar.gz"
      sha256 "4760e5d633b87b30a4607f43807877d6044aaf1c1ab05215eca6b17cacee2ea5"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.1.22/pile-0.1.22-linux-amd64.tar.gz"
      sha256 "8e8c85bd4d4638c33d0b1ca9ee850e2c073b3dd6019fe82019c23165b18a4835"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
