class Optigif < Formula
  desc "Losslessly optimize GIF files"
  homepage "https://github.com/Snesnopic/optigif"
  url "https://github.com/Snesnopic/optigif/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "34ed9b7484af182e3b72745a9fc3d28bbbfe9282e7a03a31053c71f0202751b0"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/optigif --version")
    assert_match "usage", shell_output("#{bin}/optigif --help 2>&1")
  end
end
