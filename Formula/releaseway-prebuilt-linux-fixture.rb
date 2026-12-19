# releaseway-version: 1.50474965673.1
# releaseway-source-commit: a5ee48dccb54169e7adf16a15c13663e19d55617
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50474965673.1/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "f61f6fb3081d570ceb5244bef966016f7a83d337f1658ca80ba8e96fce4a392c"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50474965673.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "f61f6fb3081d570ceb5244bef966016f7a83d337f1658ca80ba8e96fce4a392c"
    end
    depends_on arch: :x86_64
  end

  version "1.50474965673.1" if version.to_s != "1.50474965673.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
