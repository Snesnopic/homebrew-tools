class Qadmimes < Formula
  desc "Simple utility to determine file types"
  homepage "https://github.com/Snesnopic/qadmimes"
  url "https://github.com/Snesnopic/qadmimes/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "51df51fb5efc4eff08074e9c2e5eab42f6af5bee19f622d7d686185d56680517"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/qadmimes --version")
    assert_match "Usage", shell_output("#{bin}/qadmimes --help")
  end
end
