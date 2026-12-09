# releaseway-version: 1.48215622833.1
# releaseway-source-commit: 380719d0b0783aea44ec654c138f97f3a0dd7077
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48215622833.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "2d0a13ecafaf69476a04f1779f26f0255451b6d717918356f4b88738472d8883"
  license "MIT"

  depends_on :linux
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
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
