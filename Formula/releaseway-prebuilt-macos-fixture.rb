# releaseway-version: 1.50474965673.1
# releaseway-source-commit: a5ee48dccb54169e7adf16a15c13663e19d55617
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50474965673.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "d1686852f04477860cbfed76de085b405011db0855b6b44c58c06825a091f96a"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50474965673.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "d1686852f04477860cbfed76de085b405011db0855b6b44c58c06825a091f96a"
    end
    depends_on arch: :arm64
  end

  version "1.50474965673.1" if version.to_s != "1.50474965673.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
