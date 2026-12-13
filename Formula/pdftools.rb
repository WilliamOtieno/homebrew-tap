class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.0/pdftools-1.0.0-macos-aarch64.tar.gz"
      sha256 "558995952a1538910361368bb038fe8cf8ac4e125434bd446f626a84d043d306"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.0/pdftools-1.0.0-macos-x86_64.tar.gz"
      sha256 "8a31dddbd69d3cd55a738194d58f421bf266020492b92c280443937774d01de1"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.0/pdftools-1.0.0-linux-aarch64.tar.gz"
      sha256 "c3a3553751fc86afd9d02ddd77fadc2fb6fceeb48cba6e8f5ac3bffbc21408ec"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.0/pdftools-1.0.0-linux-x86_64.tar.gz"
      sha256 "71768f1a722b9452d6b8a6f06bc4df8f06ab879ed4f61dbcf3d9c943efcd9d10"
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
