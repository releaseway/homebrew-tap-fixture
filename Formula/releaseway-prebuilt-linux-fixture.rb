# releaseway-version: 1.51995960626.1
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "8b16055951404c3886cf37475662cbed802f38c9114afe1db3e1f35be4c0bc02"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "8b16055951404c3886cf37475662cbed802f38c9114afe1db3e1f35be4c0bc02"
    end
    depends_on arch: :x86_64
  end

  version "1.51995960626.1" if version.to_s != "1.51995960626.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
