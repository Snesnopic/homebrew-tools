class Vidclean < Formula
  desc "Lossless video stream and container cleaner"
  homepage "https://github.com/Snesnopic/vidclean"
  url "https://github.com/Snesnopic/vidclean.git",
      tag:   "v1.0.0",
      using: :git
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", "-DVIDCLEAN_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vidclean --version")
    assert_match "Usage", shell_output("#{bin}/vidclean --help 2>&1")
  end
end
