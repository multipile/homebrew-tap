# Written by scripts/update-formula. Change the script, not this file.
class Pile < Formula
  desc "Declare and read piles, the parts of a git repository"
  homepage "https://github.com/multipile/pile-cli"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.15/pile-0.2.15-darwin-arm64.tar.gz"
      sha256 "6a0adc38a55b9dca98bee64a35036c330a90d144bdba003c78784833261a2bc6"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.15/pile-0.2.15-darwin-amd64.tar.gz"
      sha256 "7e9e2fe0b5b5a4f33e83423d827d2958206462bb68c5c83abdc380d98dcf05db"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.15/pile-0.2.15-linux-arm64.tar.gz"
      sha256 "bb691af89a76c8e61104a3edd329b8d242e85d89fd00562545a736cc5ffb8eb6"
    end
    on_intel do
      url "https://github.com/multipile/pile-cli/releases/download/v0.2.15/pile-0.2.15-linux-amd64.tar.gz"
      sha256 "e08b0571b9d08e7878876b03f824b288bbce59d11605841327b51c803bd00d9e"
    end
  end

  def install
    bin.install "pile"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/pile version")
  end
end
