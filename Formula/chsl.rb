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
      url "https://github.com/Snesnopic/chisel/releases/download/v2.4.0/chsl-macos-arm64.tar.gz"
      sha256 "1bb10507711f3534c551542132dbb2d7f23093ecb3c335ea6b184995b14a95fb"
    end
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.4.0/chsl-macos-x64.tar.gz"
      sha256 "2e3ebada4c4f024241b1b34a83d15597d5cd70aa3395003ba5779dc125cdf5b4"
    end
  end

  on_linux do
    on_intel do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.4.0/chsl-linux-x64-gcc.tar.gz"
      sha256 "3de77ca95ac39746fb5cd1c2e7eb2faaac4bf90a78f26173eb1be8829e251362"
    end
    on_arm do
      url "https://github.com/Snesnopic/chisel/releases/download/v2.4.0/chsl-linux-arm64.tar.gz"
      sha256 "0cc68ecc5d86cda28b6a46ded80e6d5f9f3aa5df2940f3e28568506c8c07a0e0"
    end
  end

  resource "man" do
    url "https://raw.githubusercontent.com/Snesnopic/chisel/v2.4.0/chisel_cli/chsl.1"
    sha256 "4160a73a25de2d59f5619716a055dd481cad5ce188c50667c0b2610d5a222076"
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
