class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "3.0.9-next"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "2b273e9f32e4c6619f03f01de94588243981acf7482265a45d8a7c49a1c49804"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "85955c22aa8e97307b78fa775eb81af3662c28c7d54c93200636799a53f7ff8e"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "da6fe7eb4434ab97f1683c8aff4ceebafb249553d80896bb708c4e7764472afb"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "31e81bba181825ccd9b6d61c6e8e8f2a6c61b6aada6dee8e7112444acbfe683f"
    end
  end

  def install
    bin.install "filebrowser"
  end

  def caveats
    <<~EOS
      On first start, File Browser Next generates a random password for the
      "admin" account and prints it once in its output. Keep it, then change
      it in the settings.
    EOS
  end

  test do
    system bin/"filebrowser", "version"
  end
end
