# releaseway-version: 1.52038597246.1
# releaseway-source-commit: f8607a16acf9615662238c431428bc2c986b07db
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "4d0fa380400809b2b317d790ff0d9bdf21507845d78f1203effb33603e4d960c"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.52038597246.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "4d0fa380400809b2b317d790ff0d9bdf21507845d78f1203effb33603e4d960c"
    end
    depends_on arch: :x86_64
  end

  version "1.52038597246.1" if version.to_s != "1.52038597246.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
