# releaseway-version: 1.50258696714.4
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.4/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "5175409d54615ac37deb030e6397a48166b08d4b4b5ca70ca284a47488000ce3"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.4/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "5175409d54615ac37deb030e6397a48166b08d4b4b5ca70ca284a47488000ce3"
    end
    depends_on arch: :x86_64
  end

  version "1.50258696714.4" if version.to_s != "1.50258696714.4"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
