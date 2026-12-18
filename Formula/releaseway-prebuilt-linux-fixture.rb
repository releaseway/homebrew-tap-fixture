# releaseway-version: 1.50258696714.2
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
class ReleasewayPrebuiltLinuxFixture < Formula
  desc "Native Linux binary fixture for Homebrew platform acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.2/releaseway-native-fixture_linux_x86_64.tar.gz"
  sha256 "87fc7a367780c9f433dabb7593f510bb75e86b8a07234ae75973e10714ce1e1d"
  license "MIT"

  depends_on :linux
  on_linux do
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/homebrew-features-1.50258696714.2/releaseway-native-fixture_linux_x86_64.tar.gz"
      sha256 "87fc7a367780c9f433dabb7593f510bb75e86b8a07234ae75973e10714ce1e1d"
    end
    depends_on arch: :x86_64
  end

  version "1.50258696714.2" if version.to_s != "1.50258696714.2"

  def install
    bin.install "releaseway-native-fixture"
  end

  test do
    assert_match "releaseway-native-fixture #{version} linux/amd64", shell_output("#{bin}/releaseway-native-fixture --version")
  end
end
