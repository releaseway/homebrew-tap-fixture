# releaseway-version: 1.50294375373.1
# releaseway-source-commit: 1fabeed1cb45be76bc3d9021b430397e1eb4fa31
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50294375373.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "e51d3bc7a41898678fe92bed6fb4ad51588a8bfe68b0b717dc2434f3a358f204"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50294375373.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "e51d3bc7a41898678fe92bed6fb4ad51588a8bfe68b0b717dc2434f3a358f204"
    end
    depends_on arch: :x86_64
  end

  version "1.50294375373.1" if version.to_s != "1.50294375373.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
