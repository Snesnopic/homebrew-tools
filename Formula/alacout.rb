class Alacout < Formula
  desc "Lossless ALAC recompressor for MP4 and CAF files"
  homepage "https://github.com/Snesnopic/alacout"
  url "https://github.com/Snesnopic/alacout.git",
      tag:   "v1.0.0",
      using: :git
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", "-DALACOUT_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/alacout --version")
    assert_match "Usage", shell_output("#{bin}/alacout --help 2>&1")
  end
end
