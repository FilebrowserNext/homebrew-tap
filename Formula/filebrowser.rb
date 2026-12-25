class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "3.0.8.1-next"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "4f45ab1fec926adf99c765ff13c7a1582c83e47a3e995c9bb240e5fd0d352f52"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "e74311cbe496dff7211cd8f690398d4851805896816f50b652491ecec6a5efa6"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "28fe767ca024e0a3092bbf028ce673476295f4c7304a652dd35fc414d024b770"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "6a6a7fe25766af9834a616ef2b7aad969b766c0b964980b22e1ad3aa7e8e49b8"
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
