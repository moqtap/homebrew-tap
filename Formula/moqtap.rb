class Moqtap < Formula
  desc "MoQT traffic inspection and recording"
  homepage "https://github.com/moqtap/cli"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-macos.tar.gz"
      sha256 "24a65d5c90f9bf567fc46d5d5691b39c0bcc3519a4d493c2d0ac641d6126a079"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-macos.tar.gz"
      sha256 "4f2cf571a1586cbd2606a8b57d5a68558aa73e280b1b3991683be59422d8509e"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-linux.tar.gz"
      sha256 "d16c6e80f85dd39b0956f160f2b2310e949f8d0535806b0ec8fd303fd33754dd"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-linux.tar.gz"
      sha256 "1aedf8162de944f0a32cdb9831c1ed989dbf6a149e33a9b9c9be70c3ac14a883"
    end
  end

  def install
    bin.install "moqtap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moqtap --version")
  end
end
