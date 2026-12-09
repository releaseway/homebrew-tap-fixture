# releaseway-version: 1.48221555953.1
# releaseway-source-commit: f3921bef51bb64fe5662a0c1ce3f6651c3dcbfaf
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48221555953.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "d8a313d7129c5d567915d4a851a990f48b1b050c7a0aba9a35e086966a185a04"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48221555953.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "d8a313d7129c5d567915d4a851a990f48b1b050c7a0aba9a35e086966a185a04"
    end
    depends_on arch: :x86_64
  end

  version "1.48221555953.1" if version.to_s != "1.48221555953.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
