class Moqtap < Formula
  desc "MoQT traffic inspection and recording"
  homepage "https://github.com/moqtap/cli"
  version "0.1.0"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-macos.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-macos.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-linux.tar.gz"
      sha256 "PLACEHOLDER"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-linux.tar.gz"
      sha256 "PLACEHOLDER"
    end
  end

  def install
    bin.install "moqtap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moqtap --version")
  end
end
