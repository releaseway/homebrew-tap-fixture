# releaseway-version: 1.2.21
# releaseway-source-commit: 257bae6d422208332f75868642d21072058f4116
class ReleaseFixture < Formula
  desc "Deterministic release asset fixture for automation integration tests"
  homepage "https://github.com/releaseway/release-fixture"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.21/release-fixture_macos_arm64.tar.gz"
      sha256 "ecbba15694d77f19e244aadaff2137a4b2a26b3a55b3864d832830e53c7c3cb2"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.21/release-fixture_macos_x86_64.tar.gz"
      sha256 "bc0aef33353058a88c42df687946bb4027fe8c1c459e21d91868acdbd1261ac9"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.21/release-fixture_linux_arm64.tar.gz"
      sha256 "7ab2a51e7b84250ecdc5340a92fbedf359590b742d898a272de3645fc1218bbf"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.21/release-fixture_linux_x86_64.tar.gz"
      sha256 "a85f2376a8e5cdff3ef7a3654e3e5f98629bb8a45f38a569c7982676870d9419"
    end
  end

  version "1.2.21" if version.to_s != "1.2.21"

  def install
    bin.install "release-fixture"

    unless (bin/"release-fixture").file?
      odie "command_aliases.release-fixture-cli: target release-fixture must be an installed executable"
    end
    unless (bin/"release-fixture").executable?
      odie "command_aliases.release-fixture-cli: target release-fixture must be an installed executable"
    end
    if (bin/"release-fixture-cli").exist? || (bin/"release-fixture-cli").symlink?
      odie "command_aliases.release-fixture-cli: destination already exists"
    end
    unless (bin/"release-fixture").file?
      odie "command_aliases.rw-fixture: target release-fixture must be an installed executable"
    end
    unless (bin/"release-fixture").executable?
      odie "command_aliases.rw-fixture: target release-fixture must be an installed executable"
    end
    if (bin/"rw-fixture").exist? || (bin/"rw-fixture").symlink?
      odie "command_aliases.rw-fixture: destination already exists"
    end
    bin.install_symlink (bin/"release-fixture") => "release-fixture-cli"
    bin.install_symlink (bin/"release-fixture") => "rw-fixture"
  end

  test do
    ["release-fixture", "rw-fixture", "release-fixture-cli"].each do |command|
      assert_match "release-fixture #{version}", shell_output("#{bin}/#{command} --version")
    end
  end
end
