# releaseway-version: 1.52038597246.3
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.3/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "ac193d1e79649f7d9efb2f0e6b78c772891149142a2138b2b33ac0d8663e84e0"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.3/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "ac193d1e79649f7d9efb2f0e6b78c772891149142a2138b2b33ac0d8663e84e0"
    end
    depends_on arch: :x86_64
  end

  version "1.52038597246.3" if version.to_s != "1.52038597246.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
