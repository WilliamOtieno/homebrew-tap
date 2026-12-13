class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.7.0/pdftools-0.7.0-macos-aarch64.tar.gz"
      sha256 "08646c49fe5fdf99674fb68fc5de63f28cee1ecb0ffef13502fb705fa702dfeb"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.7.0/pdftools-0.7.0-macos-x86_64.tar.gz"
      sha256 "f5a366d3f5da005e7b06de882545f99642844da8382500ca447e7e07fa818662"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.7.0/pdftools-0.7.0-linux-aarch64.tar.gz"
      sha256 "1cbe5baef823605e725776dc9989f7b850d28631cefd933fbe6e0be2b1c91d4f"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.7.0/pdftools-0.7.0-linux-x86_64.tar.gz"
      sha256 "965418b80c511bd7b1070badc4a0e977dedf594f08f2cf45b11eaeccd93bdaf1"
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
