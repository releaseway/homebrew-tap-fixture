# releaseway-version: 1.50450632560.1
# releaseway-source-commit: d418d7a4fe8658a2de8933511a0f8e2962308e52
class ReleasewayPrebuiltMixedFixture < Formula
  desc "Native asymmetric binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50450632560.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "122dc717237d9cd395ae6623afd15307865c0275da614a24551901da8b837bad"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50450632560.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "122dc717237d9cd395ae6623afd15307865c0275da614a24551901da8b837bad"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50450632560.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "a5b44721f42cf09b372b4493528322d31267ade3a190f93c77e81791c3ed82df"
    end
    depends_on arch: :x86_64
  end

  version "1.50450632560.1" if version.to_s != "1.50450632560.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    target = OS.mac? ? "darwin/arm64" : "linux/amd64"
    assert_match "releaseway-native-fixture #{version} #{target}", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
