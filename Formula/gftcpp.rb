class Gftcpp < Formula
  desc "Tencent GFT image container packer/unpacker"
  homepage "https://github.com/Snesnopic/gftcpp"
  url "https://github.com/Snesnopic/gftcpp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "00d53ea090ead69058bccf538c011d60d6864203e73ea702cd1cde9c416daa50"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/gftcpp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/gftcpp --version")
    assert_match "usage", shell_output("#{bin}/gftcpp --help")
  end
end
