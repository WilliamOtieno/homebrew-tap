class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.3.0/pdftools-0.3.0-macos-aarch64.tar.gz"
      sha256 "858b98e5e78ad8a72cdce4015e5431cb0384033c249a737213d20abaa0ced4f9"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.3.0/pdftools-0.3.0-macos-x86_64.tar.gz"
      sha256 "16ca4b8357e445f05b81cbd21a666c31cd02b23c8c03991094f14fdc23657341"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.3.0/pdftools-0.3.0-linux-aarch64.tar.gz"
      sha256 "6501da8044ab758e1f3330201f2230afa77785567e16a685877ba0dc8579b25c"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.3.0/pdftools-0.3.0-linux-x86_64.tar.gz"
      sha256 "52320708a8a793e0930ee26535d0d38240f6e8a13e89bc1fb91ae7f330c916c5"
    end
  end

  def install
    bin.install "pdftools"
  end

  test do
    assert_match "pdftools #{version}", shell_output("#{bin}/pdftools version")
    png = "iVBORw0KGgoAAAANSUhEUgAAAAEAAAABCAYAAAAfFcSJAAAADUlEQVR42mP8z8BQDwAEhQGAhKmMIQAAAABJRU5ErkJggg=="
    (testpath/"dot.png").binwrite(png.unpack1("m"))
    system bin/"pdftools", "convert", "dot.png", "-o", "dot.pdf"
    assert_match "Pages: 1", shell_output("#{bin}/pdftools info dot.pdf")
  end
end
