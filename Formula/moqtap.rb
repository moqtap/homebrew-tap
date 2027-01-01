class Moqtap < Formula
  desc "MoQT traffic inspection and recording"
  homepage "https://github.com/moqtap/cli"
  version "0.1.1"
  license :cannot_represent

  on_macos do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-macos.tar.gz"
      sha256 "f35faa4e809ec9d9a6199ffafe6c87ab8568caa0ab08eaa002c1788ae59a95e5"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-macos.tar.gz"
      sha256 "c38ab8a76b2501469a3038ad57decd1960fe670862705590337e05b5a8c92096"
    end
  end

  on_linux do
    if Hardware::CPU.arm?
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-aarch64-linux.tar.gz"
      sha256 "eb034fad70e039eb265b436eb6b12df95a4f5b9f8f4ba15e5a363b3a512094e2"
    else
      url "https://github.com/moqtap/cli/releases/download/v#{version}/moqtap-x86_64-linux.tar.gz"
      sha256 "bb922c17ff471b714b4e5c4103a9e0f8e773cc2c5e4415065b09a9ddcb16fb78"
    end
  end

  def install
    bin.install "moqtap"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/moqtap --version")
  end
end
