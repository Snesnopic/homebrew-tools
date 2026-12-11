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
      url "https://github.com/Snesnopic/chisel/releases/download/v2.2.0/chsl-macos-arm64.tar.gz"
      sha256 "3a1a48e08b8a6089bdfc1c83b11909a2bf01cd741c10585fa9b78113bb425fce"
    end
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.2.0/chsl-macos-x64.tar.gz"
      sha256 "309d74c1867e406d9f0bdb38f2be39ecfa261012115c404417a871f87b8eaed4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.2.0/chsl-linux-x64-gcc.tar.gz"
      sha256 "7b55e58206285adeeaf1c8ae2de11a0eb3f7b25aeb6c65fb09d4f64577f478be"
    end
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.2.0/chsl-linux-arm64.tar.gz"
      sha256 "7d772d241ee837a14574d4c73fc9983e9d2cfbafa2b962531b11a2cdfed84ca6"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/Snesnopic/chisel/v2.2.0/chisel_cli/chsl.1"
    sha256 "4044537cf834ae603af643acdd8f3aae9f528e8e48a98dda7755cf6301ee6c8a"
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
