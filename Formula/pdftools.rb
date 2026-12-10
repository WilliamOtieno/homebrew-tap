class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.5.0/pdftools-0.5.0-macos-aarch64.tar.gz"
      sha256 "78daaa82fcafc113046b7d3c86f934a9ac35c9e5b85a786166c2c8b409756287"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.5.0/pdftools-0.5.0-macos-x86_64.tar.gz"
      sha256 "043c2e7a22f585773edbbd8011b1e486f07503f8e802ead000dbac62a2423db8"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.5.0/pdftools-0.5.0-linux-aarch64.tar.gz"
      sha256 "cb504e7cf911b629fdb49a9e0a1c789ccc6d9d335b5a02ace9fc39508c6aa805"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.5.0/pdftools-0.5.0-linux-x86_64.tar.gz"
      sha256 "34882edfac8a66829073ad00cd1d4bdaa1dfc158c269c6755bbfb5a5436e6f83"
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
