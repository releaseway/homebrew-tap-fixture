# releaseway-version: 1.50308918737.3
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.3/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "977446e3c6a2a4cdabce506cc576c9f9bfb73488837c20c3035eaa6d0498f527"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.3/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "977446e3c6a2a4cdabce506cc576c9f9bfb73488837c20c3035eaa6d0498f527"
    end
    depends_on arch: :x86_64
  end

  version "1.50308918737.3" if version.to_s != "1.50308918737.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
