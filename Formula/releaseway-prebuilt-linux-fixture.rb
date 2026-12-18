# releaseway-version: 1.50308918737.1
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "30ac47c4b7a5e05361e0f8c05bbc7831d7ccfb915df7f5c102dc4cdd0e528182"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "30ac47c4b7a5e05361e0f8c05bbc7831d7ccfb915df7f5c102dc4cdd0e528182"
    end
    depends_on arch: :x86_64
  end

  version "1.50308918737.1" if version.to_s != "1.50308918737.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
