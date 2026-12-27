# releaseway-version: 1.2.24
# releaseway-source-commit: 89e455b4985031a625a5d1c0f2142cd61ea1ffbc
class ReleaseFixture < Formula
  desc "Deterministic release asset fixture for automation integration tests"
  homepage "https://github.com/releaseway/release-fixture"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.24/release-fixture_macos_arm64.tar.gz"
      sha256 "f09dc5f5230bb59ce64aff797cafc34a3847e24c2bc1ca8b142d76c77b36dba9"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.24/release-fixture_macos_x86_64.tar.gz"
      sha256 "37e98654ce4cf2f22e537db2ee148fc7797de07acf87d3e5c772a73027500829"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.24/release-fixture_linux_arm64.tar.gz"
      sha256 "1672119677d01c34d8ee7a713c0b2632f57c624339cb76ee21f4b144048a3edd"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.24/release-fixture_linux_x86_64.tar.gz"
      sha256 "b71365a07a3ef019f6e389ccd3587832af093dad66fb1fe1f119de68ef3dcf6a"
    end
  end

  version "1.2.24" if version.to_s != "1.2.24"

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
