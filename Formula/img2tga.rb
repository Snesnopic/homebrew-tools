class Img2tga < Formula
  desc "Simple utility to convert images to TGA format"
  homepage "https://github.com/Snesnopic/img2tga"
  url "https://github.com/Snesnopic/img2tga/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "da03e88ef5a82ab132854e22bb3082c979c1ac98d4a9ec56aa4bbbf394bc75aa"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/img2tga --version")
    assert_match "Usage", shell_output("#{bin}/img2tga --help 2>&1")
  end
end
