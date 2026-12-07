class Pdftools < Formula
  desc "PDF toolkit that replaces pdftk, pdfjam and ImageMagick convert"
  homepage "https://github.com/WilliamOtieno/pdftools"
  license "MIT"

  on_macos do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.2.0/pdftools-0.2.0-macos-aarch64.tar.gz"
      sha256 "84df41f16a0c0dfc72feb34ef31f84a7ad44d86dcc9a5d9a411b95eb051d9cad"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.2.0/pdftools-0.2.0-macos-x86_64.tar.gz"
      sha256 "ae1e8afc945e92fbd7a0b43815b974003f431f5ad679e6cf7d424aab225ae379"
    end
  end

  on_linux do
    on_arm do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.2.0/pdftools-0.2.0-linux-aarch64.tar.gz"
      sha256 "8d9334084016248b1abdb35b880df14710188da95d73b92f71b73f71f50aa42f"
    end
    on_intel do
      url "https://github.com/WilliamOtieno/pdftools/releases/download/v0.2.0/pdftools-0.2.0-linux-x86_64.tar.gz"
      sha256 "6e82675de64df523dabfa255f4faa7a8fa38e565e907881c932939fd0d49d9e7"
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
