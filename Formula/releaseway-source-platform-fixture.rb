# releaseway-version: 1.50294375373.1
# releaseway-source-commit: 1fabeed1cb45be76bc3d9021b430397e1eb4fa31
# releaseway-spec-commit: 74416266a714fe4a9b3cfb7b8dbe2951b4c7e540
# releaseway-spec-path: .github/homebrew/features/source.yml
# releaseway-spec-sha256: 8e6716b1f89ec3d9bd9c2efbf0ea53ae3199f5f763bb6eff8863c682f9984228
class ReleasewaySourcePlatformFixture < Formula
  desc "Native source fixture for Homebrew platform and revision acceptance"
  homepage "https://github.com/releaseway/release-fixture"
  url "https://github.com/releaseway/release-fixture/archive/1fabeed1cb45be76bc3d9021b430397e1eb4fa31.tar.gz"
  version "1.50294375373.1"
  sha256 "779e2ec63740a4c5ddb88821e296e83654f28a5293c1d59565badf59162fa099"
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
