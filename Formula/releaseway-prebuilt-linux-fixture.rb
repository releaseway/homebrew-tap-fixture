# releaseway-version: 1.51995960626.3
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.3/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "2f699ed53538681ecfe478e27dedcb2d915f75ace0d12a12e9a062528b187d05"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.51995960626.3/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "2f699ed53538681ecfe478e27dedcb2d915f75ace0d12a12e9a062528b187d05"
    end
    depends_on arch: :x86_64
  end

  version "1.51995960626.3" if version.to_s != "1.51995960626.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
