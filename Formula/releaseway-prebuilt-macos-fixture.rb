# releaseway-version: 1.50258696714.4
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.4/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "a43e1053bf30984a9438a690df32f189290564360810de60e3614179441a5037"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.4/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "a43e1053bf30984a9438a690df32f189290564360810de60e3614179441a5037"
    end
    depends_on arch: :arm64
  end

  version "1.50258696714.4" if version.to_s != "1.50258696714.4"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
