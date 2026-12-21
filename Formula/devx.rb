class Devx < Formula
  desc "macOS project, worktree, and configuration helper"
  homepage "https://github.com/Myleshen/workflow-organizer"
  license "MIT"

  # The release ships one tarball per architecture. Homebrew no longer accepts
  # url/sha256 inside on_arm/on_intel, so pick the pair from the running CPU.
  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/Myleshen/workflow-organizer/releases/download/v0.3.0/devx-0.3.0-macos-arm64.tar.gz"
      sha256 "a0ad2c6acdb2e027530d54708a67640db8bf609348df60ef7e4108b6a02a5e06"
    else
      url "https://github.com/Myleshen/workflow-organizer/releases/download/v0.3.0/devx-0.3.0-macos-x86_64.tar.gz"
      sha256 "19d90a6270820ee732bbb3dc50d0415d13b8b8e029179c81f724175a0327cfdb"
    end
  end

  # Releases only ship macOS binaries, so Linux builds from the source tarball.
  # The launch/workspace features (open, osascript) are macOS-only and do not
  # work on Linux, but the rest of the CLI does.
  if OS.linux?
    url "https://github.com/Myleshen/workflow-organizer/archive/refs/tags/v0.3.0.tar.gz"
    sha256 "1595ce6c975e3e79dcf220000a0bfb7cf6d3dbdced72c02c12eb072352df72a6"
  end

  on_linux do
    depends_on "rust" => :build
  end

  def install
    if OS.mac?
      bin.install "devx"
      man1.install "devx.1" if File.exist?("devx.1")
    else
      # cargo install puts the devx binary in prefix/bin itself.
      system "cargo", "install", *std_cargo_args
      man1.install "docs/devx.1" if File.exist?("docs/devx.1")
    end
  end

  test do
    assert_match "devx", shell_output("#{bin}/devx --help 2>&1")
  end
end
