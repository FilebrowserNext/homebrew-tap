class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "3.0.2-next"
  license "Apache-2.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "9dda0414ed4ebc114a98ccfe1a6c38fe76d8b7d78b74e4eb511ea6f7aaf49002"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "5ed476a40ba37acdb64cfd3bec994efb2feeb1d35de6d17d222dd0dd131d4645"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "004705d92f8a88cd2e41cccebb4c819efceaeabeae10d8bb16d0df58645baceb"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "74dea0958a6cc79099cbc808b11d38d69c7650d99d21f3e3f9d931e7c47ca71d"
    end
  end

  def install
    bin.install "filebrowser"
  end

  test do
    system "#{bin}/filebrowser", "version"
  end
end
