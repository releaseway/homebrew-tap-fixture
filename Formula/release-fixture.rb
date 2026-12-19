# releaseway-version: 1.2.23
# releaseway-source-commit: 332c7e3ee0af7f3db61f57436340dcccbc856aaa
class ReleaseFixture < Formula
  desc "Deterministic release asset fixture for automation integration tests"
  homepage "https://github.com/releaseway/release-fixture"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.23/release-fixture_macos_arm64.tar.gz"
      sha256 "0847a2d18f52bd6871b16e203a7618c8a72c1d2865bdf72cc2aaf68c44eee136"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.23/release-fixture_macos_x86_64.tar.gz"
      sha256 "887ef65d3154326acacbc25421750274fd269b674a479a527f3d891f4994380c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.23/release-fixture_linux_arm64.tar.gz"
      sha256 "3467d0ff7bc307a8b545369089eeef77aca13a982c098dcf82d8f525bfc24829"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.23/release-fixture_linux_x86_64.tar.gz"
      sha256 "505ddbe704d4ec291757f26ea17f2d8df1aa7e7d322a804849452004cd0ae483"
    end
  end

  version "1.2.23" if version.to_s != "1.2.23"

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
