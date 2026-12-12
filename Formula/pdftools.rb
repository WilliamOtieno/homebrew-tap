class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.6.0/pdftools-0.6.0-macos-aarch64.tar.gz"
      sha256 "69d2d9093f62f9f185cc7aff039b3b05216658eced21adecaac7c7d746ee626b"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.6.0/pdftools-0.6.0-macos-x86_64.tar.gz"
      sha256 "69153079532969b398f4048de0a4d182866dd707365b7ac0afe45bf6d5ac399e"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.6.0/pdftools-0.6.0-linux-aarch64.tar.gz"
      sha256 "83029b72f4c6337643a7db23634a5ae56b3d5ca614a0700ad9b53e4e922d8b0e"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.6.0/pdftools-0.6.0-linux-x86_64.tar.gz"
      sha256 "8523882b48192e12e8574f5414cd6f27926837955ee417b4fd1b8ea6761eb156"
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
