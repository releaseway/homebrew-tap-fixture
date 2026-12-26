# releaseway-version: 1.51995960626.4
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.4/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "1c4f7193a8b5f54186f514b6d3106fe5ab463b8b6948a5ec341d983d60e77e36"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.4/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "1c4f7193a8b5f54186f514b6d3106fe5ab463b8b6948a5ec341d983d60e77e36"
    end
    depends_on arch: :x86_64
  end

  version "1.51995960626.4" if version.to_s != "1.51995960626.4"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
