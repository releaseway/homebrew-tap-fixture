# releaseway-version: 1.50450632560.1
# releaseway-source-commit: d418d7a4fe8658a2de8933511a0f8e2962308e52
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50450632560.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "122dc717237d9cd395ae6623afd15307865c0275da614a24551901da8b837bad"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50450632560.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "122dc717237d9cd395ae6623afd15307865c0275da614a24551901da8b837bad"
    end
    depends_on arch: :arm64
  end

  version "1.50450632560.1" if version.to_s != "1.50450632560.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
