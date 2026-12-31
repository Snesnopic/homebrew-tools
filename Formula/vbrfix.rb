class Vbrfix < Formula
  desc "Simple utility to repair MP3 VBR file headers to fix seek issues"
  homepage "https://github.com/Snesnopic/vbrfix"
  url "https://github.com/Snesnopic/vbrfix/archive/refs/tags/v0.35.0.tar.gz"
  sha256 "df2b94a2770c02b3240cfa4de99a2fef8cacd7f9cf6cea518128cdfccb23d838"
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
