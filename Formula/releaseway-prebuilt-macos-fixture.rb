# releaseway-version: 1.50258696714.3
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltMacosFixture < Formula
  desc "Native Apple Silicon binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.3/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "5da1d951deef12678ef09e1df6ec07b32d707fd6520b3475b352cd77ecbf5a9a"
  license "MIT"

  depends_on :macos
  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.3/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "5da1d951deef12678ef09e1df6ec07b32d707fd6520b3475b352cd77ecbf5a9a"
    end
    depends_on arch: :arm64
  end

  version "1.50258696714.3" if version.to_s != "1.50258696714.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} darwin/arm64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
