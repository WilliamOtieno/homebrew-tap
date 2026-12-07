class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.1/pdftools-0.1.1-macos-aarch64.tar.gz"
      sha256 "73831a6229fa5ef3c7974f3f8b56e89428a718c9bc2e589d51fac09e1a383ff3"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.1/pdftools-0.1.1-macos-x86_64.tar.gz"
      sha256 "8a2f76b7b0443ed080b4d309523363d106cecd776cf4dd8f387276caf891c6ab"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.1/pdftools-0.1.1-linux-aarch64.tar.gz"
      sha256 "33968eebd0f43bbb786fa9c9a1bd0f7547d582d311db859ca56194ce42031d0a"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.1/pdftools-0.1.1-linux-x86_64.tar.gz"
      sha256 "8896b78910f09e12d598777a299faa7045279f075ee344ce20ee8baced110c56"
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
