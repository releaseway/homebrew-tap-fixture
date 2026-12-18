# releaseway-version: 1.50258696714.2
# releaseway-source-commit: 206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5
# releaseway-spec-commit: eb3bcaf87feb9b0b98de70a8653762fbb83d3394
# releaseway-spec-path: .github/homebrew/features/source.yml
# releaseway-spec-sha256: 8e6716b1f89ec3d9bd9c2efbf0ea53ae3199f5f763bb6eff8863c682f9984228
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/206d00d6e59fa3e38743f71bb5fd4b771e0a1bd5.tar.gz"
  version "1.50258696714.2"
  sha256 "a573e5bb0bb7f5c84b807640fb991dac14c455870f7b4cb875b5f95d55b9fd88"
  license "MIT"
  revision 1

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
