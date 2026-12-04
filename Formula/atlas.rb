class Atlas < Formula
  desc "Index every Markdown and HTML artifact under your scanned roots"
  homepage "https://github.com/Myleshen/atlas"
  url "https://github.com/Myleshen/atlas/releases/download/v1.11.1/atlas-1.11.1.tar.gz"
  sha256 "0e6a605a436010b46c1e3d5b943433868258a91d8bbda4aa5971d1bea81f5d84"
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
      inreplace "atlas", "#!/usr/bin/env python3", "#!#{formula_opt_bin("python@3.13")}/python3.13"
    end

    bin.install "atlas"
  end

  test do
    assert_match "self-test ok", shell_output("#{bin}/atlas --self-test")
  end
end
