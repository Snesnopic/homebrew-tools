class Rdbcpp < Formula
  desc "Tencent RDB archive packer/unpacker"
  homepage "https://github.com/Snesnopic/rdbcpp"
  url "https://github.com/Snesnopic/rdbcpp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "638b3386b29b785e7942df24b93c5dff53c11234e1a10c241d9a07cb8e4f12f3"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/rdbcpp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rdbcpp --version")
    assert_match "usage", shell_output("#{bin}/rdbcpp --help")
  end
end
