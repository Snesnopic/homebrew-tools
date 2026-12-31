class Mp3packercpp < Formula
  desc "C++ port of mp3packer for lossless MP3 optimization"
  homepage "https://github.com/Snesnopic/mp3packercpp"
  url "https://github.com/Snesnopic/mp3packercpp/archive/refs/tags/v1.4.0.tar.gz"
  sha256 "aa3ecd128dbac11c41484b6b94a838b6177111a1622048a1c90d89496975ed8a"
  license "MIT"

  depends_on "cmake" => :build

  def install
    system "cmake", "-S", ".", "-B", "build", *std_cmake_args
    system "cmake", "--build", "build"
    bin.install "build/bin/mp3packercpp"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/mp3packercpp --version")
    assert_match "Usage", shell_output("#{bin}/mp3packercpp --help")
  end
end
