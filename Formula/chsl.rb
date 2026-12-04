class Chsl < Formula
  desc "Lossless file optimizer, supporting 160+ types, multithreading and recursive optimization (files inside other files)"
  homepage "https://github.com/Snesnopic/chisel"
  license "MIT"

  head do
    url "https://github.com/Snesnopic/chisel.git", branch: "main"
    depends_on "cmake" => :build
    depends_on "rust" => :build
  end

  on_macos do
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.1.0/chsl-macos-arm64.tar.gz"
      sha256 "772fda6fd751076e813a3b50ba679855f0fed72c253ee506b67476e9a24ecd38"
    end
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.1.0/chsl-macos-x64.tar.gz"
      sha256 "e569ad07619f172f2d156633cc5697e44ab25022aa21788dae50afdd87ec5697"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.1.0/chsl-linux-x64-gcc.tar.gz"
      sha256 "80b7558e3a2d256a45d98796f30c272d349ba2abfe60e0937501d5d8d62350f1"
    end
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.1.0/chsl-linux-arm64.tar.gz"
      sha256 "a0e32c490673825d20b548374204a408761abd14d49437ddfab4274e35ca0f9c"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/Snesnopic/chisel/v2.1.0/chisel_cli/chsl.1"
    sha256 "208229a0c0a90e8b1a9c932c80ca7dcb59a46ae68074a2dfc4101b2639551e37"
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
