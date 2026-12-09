# releaseway-version: 1.48221555953.1
# releaseway-source-commit: f3921bef51bb64fe5662a0c1ce3f6651c3dcbfaf
# releaseway-spec-commit: b6626c221559df60d86e453d8c9aa25020d40bf4
# releaseway-spec-path: .github/homebrew/features/source.yml
# releaseway-spec-sha256: 8e6716b1f89ec3d9bd9c2efbf0ea53ae3199f5f763bb6eff8863c682f9984228
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/f3921bef51bb64fe5662a0c1ce3f6651c3dcbfaf.tar.gz"
  version "1.48221555953.1"
  sha256 "e19280008f83c604190b65284a901b14fe6228fab655804c9afbbd78f216c89f"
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
