# releaseway-version: 1.50474965673.1
# releaseway-source-commit: a5ee48dccb54169e7adf16a15c13663e19d55617
# releaseway-spec-commit: 0a265b977e00607580f4bd8bb8b80b03bccb51cf
# releaseway-spec-path: .github/homebrew/features/source.yml
# releaseway-spec-sha256: 8e6716b1f89ec3d9bd9c2efbf0ea53ae3199f5f763bb6eff8863c682f9984228
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/a5ee48dccb54169e7adf16a15c13663e19d55617.tar.gz"
  version "1.50474965673.1"
  sha256 "2ebfee1928c5329e5bc3634e6e4934f6112064b5096b58cb59cd9954dde12b48"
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
