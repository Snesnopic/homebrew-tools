class Aacpacker < Formula
  desc "Lossless AAC repacker for ADTS and MP4 files"
  homepage "https://github.com/Snesnopic/aacpacker"
  url "https://github.com/Snesnopic/aacpacker.git",
      tag:   "v1.0.0",
      using: :git
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", "-DAACPACKER_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/aacpacker --version")
    assert_match "Usage", shell_output("#{bin}/aacpacker --help 2>&1")
  end
end
