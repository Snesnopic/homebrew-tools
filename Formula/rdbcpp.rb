class Rdbcpp < Formula
  desc "Tencent RDB archive packer/unpacker"
  homepage "https://github.com/Snesnopic/rdbcpp"
  url "https://github.com/Snesnopic/rdbcpp/archive/refs/tags/v1.1.0.tar.gz"
  sha256 "37496b88161bd4efa4a5303240f8eac4ea105cba703a603e8b057972e6f5317c"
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
