# releaseway-version: 1.46777266958.1
# releaseway-source-commit: efb971c3380d09c75475578375246b82006941ef
class ReleasewayPrebuiltMixedFixture < Formula
  desc "Native asymmetric binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.46777266958.1/releaseway-native-fixture_macos_arm64.tar.gz"
  sha256 "81592b612687770f8591dd30ebf4d3a33b432db8c2dbe839f1f488e72dadcf1f"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.46777266958.1/releaseway-native-fixture_macos_arm64.tar.gz"
      sha256 "81592b612687770f8591dd30ebf4d3a33b432db8c2dbe839f1f488e72dadcf1f"
    end
    depends_on arch: :arm64
  end

  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.46777266958.1/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "a29930fd30b614c2f4dafa5a77d7d168dc9ca268223780feb202445fb8953f82"
    end
    depends_on arch: :x86_64
  end

  version "1.46777266958.1" if version.to_s != "1.46777266958.1"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    target = OS.mac? ? "darwin/arm64" : "linux/amd64"
    assert_match "releaseway-native-fixture #{version} #{target}", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
