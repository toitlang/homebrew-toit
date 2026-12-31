# Copyright (C) 2026 Toit contributors
# Use of this source code is governed by an MIT-style license that can be
# found in the LICENSE file.

class Toit < Formula
  desc "High-level language for microcontrollers and general-purpose applications"
  homepage "https://toitlang.org/"
  url "https://github.com/toitlang/toit/releases/download/v2.0.0/toit-v2.0.0-with-submodules.tar.gz"
  sha256 "9851b8230031503a737b20c75113546598ae69d89a5ea45b0a084764309a8798"
  license all_of: ["LGPL-2.1-only", "MIT"]
  head "https://github.com/toitlang/toit.git", branch: "master"

  livecheck do
    url :head
    regex(/^v?(\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?)$/i)
    strategy :github_releases do |json, regex|
      json.filter_map do |release|
        next if release["draft"]

        release["tag_name"]&.[](regex, 1)
      end
    end
  end

  option "without-esptool", "Install without the ESP32 flashing tool"

  depends_on "cmake" => :build
  depends_on "ninja" => :build
  depends_on "esptool" => :recommended
  uses_from_macos "zlib"

  def install
    system "cmake", "-S", ".", "-B", "build", "-G", "Ninja", "-DBUILD_TESTING=OFF", *std_cmake_args
    system "cmake", "--build", "build"
    system "cmake", "--install", "build"
  end

  test do
    (testpath/"hello.toit").write <<~TOIT
      main:
        print "Hello from Toit"
    TOIT

    assert_equal "Hello from Toit\n", shell_output("#{bin}/toit run hello.toit")

    sdk = JSON.parse(shell_output("#{bin}/toit info sdk --output-format json"))
    assert_equal prefix.to_s, sdk.fetch("path")
  end
end
