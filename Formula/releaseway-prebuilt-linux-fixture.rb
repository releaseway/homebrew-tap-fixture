# releaseway-version: 1.50308918737.4
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.4/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "1b6cb6792ae9c648356010294fa5cbe3e0f54bd2c2cc38d6e57d0e453237f41f"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.4/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "1b6cb6792ae9c648356010294fa5cbe3e0f54bd2c2cc38d6e57d0e453237f41f"
    end
    depends_on arch: :x86_64
  end

  version "1.50308918737.4" if version.to_s != "1.50308918737.4"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
