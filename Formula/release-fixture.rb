# releaseway-version: 1.2.22
# releaseway-source-commit: 2c24bf57427433ffc5c588772f974e9aec43299a
class ReleaseFixture < Formula
  desc "Deterministic release asset fixture for automation integration tests"
  homepage "https://github.com/releaseway/release-fixture"
  license "MIT"
  version_scheme 1

  on_macos do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.22/release-fixture_macos_arm64.tar.gz"
      sha256 "5efef52fade96d2f764815a070f880010249d0ac39c7f0146c0966945e69ffa7"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.22/release-fixture_macos_x86_64.tar.gz"
      sha256 "e6bcd65424811f5c24e51fbe1fe6917954b227f21657dbaf2e2d024a178ed62f"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.22/release-fixture_linux_arm64.tar.gz"
      sha256 "d59635ed8f435ee0a65f992dca90aa5bdf901be7658bd91703d1aa2b6618eacb"
    end
    on_intel do
      url "https://github.com/releaseway/release-fixture/releases/download/v1.2.22/release-fixture_linux_x86_64.tar.gz"
      sha256 "a8fad98256145f01c504141794293fd10822998c3cc010ce088e50b230f9c5fb"
    end
  end

  version "1.2.22" if version.to_s != "1.2.22"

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
