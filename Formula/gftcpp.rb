class Gftcpp < Formula
  desc "Tencent GFT image container packer/unpacker"
  homepage "https://github.com/Snesnopic/gftcpp"
  url "https://github.com/Snesnopic/gftcpp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "67769c05c2a8f438ee333d4b775a1b6e709318ec58143f3871d1ba89a27e8c3c"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/gftcpp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gftcpp --version")
    assert_match "usage", shell_output("#{bin}/gftcpp --help")
  end
end
