# releaseway-version: 1.50258696714.3
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.3/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "ab4de68e4ca60dcbd0e5e426e0161f38bc43ff233e1624e8464b6ab8d7a6b7b2"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.3/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "ab4de68e4ca60dcbd0e5e426e0161f38bc43ff233e1624e8464b6ab8d7a6b7b2"
    end
    depends_on arch: :x86_64
  end

  version "1.50258696714.3" if version.to_s != "1.50258696714.3"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
