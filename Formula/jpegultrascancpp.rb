class Jpegultrascancpp < Formula
  desc "Find the progressive scan script that makes a JPEG smallest, losslessly"
  homepage "https://github.com/Snesnopic/jpegultrascancpp"
  url "https://github.com/Snesnopic/jpegultrascancpp.git",
      tag:   "v1.0.0",
      using: :git
  license "Apache-2.0"

  depends_on "cmake" => :build

  resource "libjpeg-turbo" do
    url "https://github.com/libjpeg-turbo/libjpeg-turbo/releases/download/3.2.0/libjpeg-turbo-3.2.0.tar.gz"
    sha256 "6f30092cef9fb839779646608f4ee14ae3cbac989c47fa05e841b0841f09878e"
  end

  def install
    libjpeg = resource("libjpeg-turbo").cached_download
    system "cmake", "-S", ".", "-B", "build", "-DJPEGULTRASCAN_LIBJPEG_TURBO_URL=#{libjpeg}", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
    (pkgshare/"licenses").install Dir["licenses/*"]
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/jpegultrascancpp --version")
    assert_match "usage", shell_output("#{bin}/jpegultrascancpp --help 2>&1")
  end
end
