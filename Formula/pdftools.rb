class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.2/pdftools-1.0.2-macos-aarch64.tar.gz"
      sha256 "4bcff693740c639462e148f63f01db4aa231681556c0fe1442bc0f918a661f59"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.2/pdftools-1.0.2-macos-x86_64.tar.gz"
      sha256 "6311c6deb4c3217f783b1f2de48af60cb5ed855476463a30061d474447470a4c"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.2/pdftools-1.0.2-linux-aarch64.tar.gz"
      sha256 "9f6b081fa21a6bfb3aaed8fa71667c9307227140df6b374992a047612ca1204c"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v1.0.2/pdftools-1.0.2-linux-x86_64.tar.gz"
      sha256 "345141a12fde99fc799c064547c75e31978737b67b2ba04cac2d878823f1ba8b"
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
