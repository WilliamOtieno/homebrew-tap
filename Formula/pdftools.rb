class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.0/pdftools-0.1.0-macos-aarch64.tar.gz"
      sha256 "fcc31f078058f7cea0d6a590cccabb0f8f9cd2a06c02abad50ab572660202212"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.0/pdftools-0.1.0-macos-x86_64.tar.gz"
      sha256 "3f9d72c13dabd8bd5da046885f2ed7bd1255d56223dd428aa5bf5e4880b730b6"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.0/pdftools-0.1.0-linux-aarch64.tar.gz"
      sha256 "1d08879cea365ab9a5f45212584f26321b6e378110c9652ed322e26da54d56c8"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.1.0/pdftools-0.1.0-linux-x86_64.tar.gz"
      sha256 "7fce16dd29867207295aca5dd99ccf46208638156f37cdf105018bb39e91da68"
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
