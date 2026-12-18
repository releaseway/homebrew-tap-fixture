# releaseway-version: 1.50308918737.2
# releaseway-source-commit: 4e1c12dd929bf8a117ea89299d5c2947cdcab77e
# releaseway-spec-commit: 84f4198960dcc4d8364bf05c108fcec79cbd0a7a
# releaseway-spec-path: .github/homebrew/features/source.yml
# releaseway-spec-sha256: 8e6716b1f89ec3d9bd9c2efbf0ea53ae3199f5f763bb6eff8863c682f9984228
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/4e1c12dd929bf8a117ea89299d5c2947cdcab77e.tar.gz"
  version "1.50308918737.2"
  sha256 "731f682bd8aa7da65296908531017f957fa81b7cf7a3c8dff919b3dc716150d7"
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
