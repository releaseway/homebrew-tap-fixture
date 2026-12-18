# releaseway-version: 1.50308918737.3
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.3/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "8103851aad217f6db4761910ed2c5473d72143d8e0adcdf65dbff70306c2e8d2"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.3/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "8103851aad217f6db4761910ed2c5473d72143d8e0adcdf65dbff70306c2e8d2"
    end
    depends_on arch: :arm64
  end

  version "1.50308918737.3" if version.to_s != "1.50308918737.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
