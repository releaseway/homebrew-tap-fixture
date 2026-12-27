# releaseway-version: 1.52038597246.3
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.3/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "a8d9c91e3513b0b371dc9cfa898d6bb8989f885f752239a3fc9685c244ade210"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.3/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "a8d9c91e3513b0b371dc9cfa898d6bb8989f885f752239a3fc9685c244ade210"
    end
    depends_on arch: :arm64
  end

  version "1.52038597246.3" if version.to_s != "1.52038597246.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
