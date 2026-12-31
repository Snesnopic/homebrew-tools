class Qadmimes < Formula
  desc "Simple utility to determine file types"
  homepage "https://github.com/Snesnopic/qadmimes"
  url "https://github.com/Snesnopic/qadmimes/archive/refs/tags/v1.2.0.tar.gz"
  sha256 "d2886b24d61f8d91ed781de0a00827d25b8e38ea3248c1b6721f6f3de2f20d53"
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
