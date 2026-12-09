# releaseway-version: 1.48221555953.1
# releaseway-source-commit: f3921bef51bb64fe5662a0c1ce3f6651c3dcbfaf
class ReleasewayPrebuiltMixedFixture < Formula
  desc "Native asymmetric binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48221555953.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "6615d194c3ba2befd305536a4c1e668d4701b866d32692ede153de3d0a9c7aef"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.48221555953.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "6615d194c3ba2befd305536a4c1e668d4701b866d32692ede153de3d0a9c7aef"
    end
    depends_on arch: :arm64
  end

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
    target = OS.mac? ? "darwin/arm64" : "linux/amd64"
    assert_match "releaseway-native-fixture #{version} #{target}", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
