class Aven < Formula
  desc "Local-first task manager CLI and sync server"
  homepage "https://github.com/raine/aven"
  version "0.1.58"
  license "MIT"

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/raine/aven/releases/download/v0.1.58/aven-darwin-arm64-app.tar.gz"
      sha256 "47d1f3e1821e1308dae42b822706baf9395977786fe2420ead19825a7ff46e74"
    else
      url "https://github.com/raine/aven/releases/download/v0.1.58/aven-darwin-amd64-app.tar.gz"
      sha256 "f0c75cb67bb1d86e678af0d4261572f01323feec1b42c804e363b2877952c44d"
    end
  end

  on_linux do
    if Hardware::CPU.arm? && Hardware::CPU.is_64_bit?
      url "https://github.com/raine/aven/releases/download/v0.1.58/aven-linux-arm64.tar.gz"
      sha256 "81d3286030d99090e2cab3a5cac0a05f5c3a97239c0d2197da85098d0c60a859"
    else
      url "https://github.com/raine/aven/releases/download/v0.1.58/aven-linux-amd64.tar.gz"
      sha256 "f8989df9771e87507b73ee40230b678aa380f32f457a17541f631de2a51d6585"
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
