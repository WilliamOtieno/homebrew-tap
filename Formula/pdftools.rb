class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.4.0/pdftools-0.4.0-macos-aarch64.tar.gz"
      sha256 "da1d7beff3d4a108950bc42da66e8bb9fb7c85b2ebcd6d1a1a6300853f9525ec"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.4.0/pdftools-0.4.0-macos-x86_64.tar.gz"
      sha256 "8091559e16831c4c408e9605203c045266a816e19e47cae53224944bfefbf7fd"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.4.0/pdftools-0.4.0-linux-aarch64.tar.gz"
      sha256 "c213a27f4365a7b55653533ba8e44217b3703a4940371eaf64b3dd293e8faec7"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.4.0/pdftools-0.4.0-linux-x86_64.tar.gz"
      sha256 "6f4a1223b8f4821f09471b474e8603eaab3d9e7e6412a0013e5f5e2e2cd0f2fb"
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
