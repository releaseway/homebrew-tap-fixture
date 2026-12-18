# releaseway-version: 1.50308918737.1
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "d172796373eb0177739bbf5f100ae7ed6acd4b96d3fc7b9370f2d5c93705ec15"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "d172796373eb0177739bbf5f100ae7ed6acd4b96d3fc7b9370f2d5c93705ec15"
    end
    depends_on arch: :arm64
  end

  version "1.50308918737.1" if version.to_s != "1.50308918737.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
