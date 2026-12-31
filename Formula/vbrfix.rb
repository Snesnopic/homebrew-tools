class Vbrfix < Formula
  desc "Simple utility to repair MP3 VBR file headers to fix seek issues"
  homepage "https://github.com/Snesnopic/vbrfix"
  url "https://github.com/Snesnopic/vbrfix/archive/refs/tags/v0.35.0.tar.gz"
  sha256 "5444c5999468362456207d60f145fdbd9eb4777e024522ea50268a74817c6f85"
  license "GPL-2.0-or-later"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/vbrfix --version")
    assert_match "Usage", shell_output("#{bin}/vbrfix --help")
  end
end
