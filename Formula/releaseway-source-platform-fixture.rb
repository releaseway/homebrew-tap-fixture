# releaseway-version: 1.50450632560.1
# releaseway-source-commit: d418d7a4fe8658a2de8933511a0f8e2962308e52
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/d418d7a4fe8658a2de8933511a0f8e2962308e52.tar.gz"
  version "1.50450632560.1"
  sha256 "05ef7fb4fbcd4179ee5efaa254392b6b15cc0b40b846da91d94eb7ff932354f7"
  license "MIT"

  depends_on "go" => :build

  def install
    ENV["CGO_ENABLED"] = "0"
    cd "native-fixture" do
      system "go", "build", "-buildvcs=false", *std_go_args(output: bin/"releaseway-native-fixture", ldflags: "-s -w -X main.version=#{version}")
    end
  end

  test do
    output = shell_output("#{bin}/releaseway-native-fixture --version")
    assert_match "releaseway-native-fixture #{version}", output
    os = OS.mac? ? "darwin" : "linux"
    arch = Hardware::CPU.arm? ? "arm64" : "amd64"
    assert_match "#{os}/#{arch}", output
  end
end
