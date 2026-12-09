# releaseway-version: 1.48215622833.1
# releaseway-source-commit: 380719d0b0783aea44ec654c138f97f3a0dd7077
class ReleasewayPrebuiltMixedFixture < Formula
  desc "Native asymmetric binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48215622833.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "220915f73616a906cb8e5865b33596813cb1b6e0e80fb6b1c3206716ec5def70"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48215622833.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "220915f73616a906cb8e5865b33596813cb1b6e0e80fb6b1c3206716ec5def70"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48215622833.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "2d0a13ecafaf69476a04f1779f26f0255451b6d717918356f4b88738472d8883"
    end
    depends_on arch: :x86_64
  end

  version "1.48215622833.1" if version.to_s != "1.48215622833.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    target = OS.mac? ? "darwin/arm64" : "linux/amd64"
    assert_match "releaseway-native-fixture #{version} #{target}", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
