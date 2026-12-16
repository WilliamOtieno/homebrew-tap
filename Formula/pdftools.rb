class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.1/pdftools-1.0.1-macos-aarch64.tar.gz"
      sha256 "cb2da2a9c5dbcc4438d12eda3330c919184ffac9b289a24f4d8ab8b59b88d80e"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.1/pdftools-1.0.1-macos-x86_64.tar.gz"
      sha256 "92215b3734428030a93b53b84879eefbea531c3c74d52ce221a927bbbcf12a95"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.1/pdftools-1.0.1-linux-aarch64.tar.gz"
      sha256 "f1a798d5f8288e3d1f589b44cc1f7de64d98be1742b2f1d83f109a3b30438efa"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.1/pdftools-1.0.1-linux-x86_64.tar.gz"
      sha256 "c453aa2809d2686f265d9af7650fdddfbbffa5480d0d6109592bbaf620400040"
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
