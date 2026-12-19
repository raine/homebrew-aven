class Aven < Formula
  desc "Local-first task manager CLI and sync server"
  homepage "https://github.com/raine/aven"
  version "0.1.57"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/aven/releases/download/v0.1.57/aven-darwin-arm64-app.tar.gz"
      sha256 "291fc8799d5a94bc9cf871564b9bb9190c31381f3b48e1ab99aac92c0a0b0881"
    else
      url "https://github.com/raine/aven/releases/download/v0.1.57/aven-darwin-amd64-app.tar.gz"
      sha256 "e8df9be38a1b846d801b9c18c4d5d0dea8c34afe8d16ccbc59513b4cdd8364b6"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/aven/releases/download/v0.1.57/aven-linux-arm64.tar.gz"
      sha256 "076a5c38fce62a76f80895002422c6397f68b75c55afa94b7ab64ec0449c9dd8"
    else
      url "https://github.com/raine/aven/releases/download/v0.1.57/aven-linux-amd64.tar.gz"
      sha256 "a38b16c8788f08637cddd56e50bc6bf811e7db520b7bc8b212ac1ad72d953eef"
    end
  end

  def install
    if OS.mac?
      # Homebrew stages an archive with one top-level directory from inside
      # it, so the working directory is Aven.app.
      (prefix/"Aven.app").install "Contents"
      bin.install_symlink prefix/"Aven.app/Contents/MacOS/aven"
    else
      bin.install "aven"
    end
    generate_completions_from_executable(bin/"aven", "completions")
  end

  test do
    assert_match "Local-first task manager", shell_output("#{bin}/aven --help")
    if OS.mac?
      system "/usr/bin/codesign", "--verify", "--strict", prefix/"Aven.app"
      assert_match "Identifier=fi.zendit.Aven", shell_output("/usr/bin/codesign -dv #{prefix}/Aven.app 2>&1")
    end
  end
end
