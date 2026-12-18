# releaseway-version: 1.50258696714.1
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltMixedFixture < Formula
  desc "Native asymmetric binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "31d8abfbe5d7d57619e7898e5618e9dde268c21c8c90464d2a93b107cb369334"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "31d8abfbe5d7d57619e7898e5618e9dde268c21c8c90464d2a93b107cb369334"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "7b2ddeedeb5b4789fea4eb0a42851cfd290ffbf7afb68264a6361b8c4f5422c0"
    end
    depends_on arch: :x86_64
  end

  version "1.50258696714.1" if version.to_s != "1.50258696714.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    target = OS.mac? ? "darwin/arm64" : "linux/amd64"
    assert_match "releaseway-native-fixture #{version} #{target}", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
