# releaseway-version: 1.2.20
# releaseway-source-commit: 52e36c3929316cdfdfa9c991d12071842f63ddd0
class ReleaseFixture < Formula
  desc "Deterministic release asset fixture for automation integration tests"
  homepage "https://github.com/releaseway/release-fixture"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.20/release-fixture_macos_arm64.tar.gz"
      sha256 "928a9e452d7f2721f5113f096dff650ff96c907d4c02e06c36dfb828009ab95b"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.20/release-fixture_macos_x86_64.tar.gz"
      sha256 "9d4b111a3f47d30652fcc7800ff93639e96ea1b1d353671faa46ded17404cd0e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.20/release-fixture_linux_arm64.tar.gz"
      sha256 "c52bcafe4044cb1deaa1da0bbc898143c1d141db73fe442b30bf91fae83a99e2"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.20/release-fixture_linux_x86_64.tar.gz"
      sha256 "ea67ec44c3aafa7e3db2c04d34ccbdad6a5afdfa3d2f0088c041e9d7559f5f4f"
    end
  end

  version "1.2.20" if version.to_s != "1.2.20"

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
