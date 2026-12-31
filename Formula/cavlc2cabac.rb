class Cavlc2cabac < Formula
  desc "Lossless H.264 transcoder from CAVLC to CABAC"
  homepage "https://github.com/Snesnopic/cavlc2cabac"
  url "https://github.com/Snesnopic/cavlc2cabac.git",
      tag:   "v1.0.0",
      using: :git
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", "-DCAVLC2CABAC_BUILD_TESTS=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/cavlc2cabac --version")
    assert_match "Usage", shell_output("#{bin}/cavlc2cabac --help 2>&1")
  end
end
