class Atlas < Formula
  desc "Index every Markdown and HTML artifact under your scanned roots"
  homepage "https://github.com/Myleshen/atlas"
  url "https://github.com/Myleshen/atlas/releases/download/v1.11.0/atlas-1.11.0.tar.gz"
  sha256 "22aeee1526aa7ea6fa8b62bdcccd2d57bf6c3b5d49ebded8ee6fe12ff9c23a08"
  license "MIT"

  depends_on "cmark-gfm"
  uses_from_macos "python"

  # Linuxbrew does not guarantee a python3 on PATH, so depend on the formula and
  # point the installed script's shebang at it. macOS keeps the system python.
  on_linux do
    depends_on "python@3.13"
  end

  def install
    if OS.linux?
      inreplace "atlas", "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.13")}/python3"
    end

    bin.install "atlas"
  end

  test do
    assert_match "self-test ok", shell_output("#{bin}/atlas --self-test")
  end
end
