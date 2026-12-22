class Chsl < Formula
  desc "Lossless file optimizer, supporting 80+ formats, multithreading and recursive optimization (files inside other files)"
  homepage "https://github.com/Snesnopic/chisel"
  license "MIT"

  head do
    url "https://github.com/Snesnopic/chisel.git", branch: "main"
    depends_on "cmake" => :build
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.3.0/chsl-macos-arm64.tar.gz"
      sha256 "c43b3727fa1c69c983a38fe5730e7f191374813a6214b2188b671bd2b9d20084"
    end
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.3.0/chsl-macos-x64.tar.gz"
      sha256 "2bf0b8ec9eef152b2fa887aae7ae1af750c3d13aaf469bb2083e1ba11b06bd49"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.3.0/chsl-linux-x64-gcc.tar.gz"
      sha256 "823e0a4e3ecbd49789abd18d52343761496afe52ef2e8bd9dfa0f97a96f0917e"
    end
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.3.0/chsl-linux-arm64.tar.gz"
      sha256 "f4b0344dfe8e5e5d04a88d1dd4ea3dc1fad1b4dfea1423abd48f6894b0b19513"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/Snesnopic/chisel/v2.3.0/chisel_cli/chsl.1"
    sha256 "096b3515ac93c3b867cf7590379e5e46d6148ca9f88dcd294a8c8bd5829d21e2"
  end

  def install
    if build.head?
      system "cmake", "-S", ".", "-B", "build", *std_cmake_args
      system "cmake", "--build", "build", "--config", "Release"
      bin.install "bin/Release/chsl"
      man1.install "chisel_cli/chsl.1"
    else
      bin.install "chsl"
      resource("man").stage { man1.install "chsl.1" }
      if OS.mac?
        # the release tarballs carry a quarantine flag that makes macOS kill the binary
        chmod "u+w", bin/"chsl"
        quiet_system "/usr/bin/xattr", "-d", "com.apple.quarantine", bin/"chsl"
      end
    end
  end

  def caveats
    return unless OS.mac?

    <<~EOS
      A native macOS app is available too:
        brew install --cask snesnopic/tools/chisel
    EOS
  end

  test do
    assert_match "chisel", shell_output("#{bin}/chsl --help")
    assert_path_exists man1/"chsl.1"
  end
end
