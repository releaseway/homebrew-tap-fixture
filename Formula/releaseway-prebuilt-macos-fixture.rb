# releaseway-version: 1.50308918737.4
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.4/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "df00f95675c3ba63496e352f8f4299e8ef89d74d8a039acdb8b9778aeed8279c"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50308918737.4/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "df00f95675c3ba63496e352f8f4299e8ef89d74d8a039acdb8b9778aeed8279c"
    end
    depends_on arch: :arm64
  end

  version "1.50308918737.4" if version.to_s != "1.50308918737.4"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
