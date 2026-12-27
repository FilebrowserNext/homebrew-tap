class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "3.0.9-next"
  revision 1
  license "PolyForm-Noncommercial-1.0.0"

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "913355cfc0ad3324fe3d400c22d361a9c5eae47ae01abe49f7e4c8a3bb03208c"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "c7007fa2aee7d55706ae8c869dd0da2a9d331ba9cd4033ab1d1af54bdb1005a3"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "87f839749c814c28df27873b29ed7e756768d2dc81b6869fd9fad82c79788ca6"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "889e35455291a1c3169649cbf10b11bfcdfe679b9da37606fed92a4b203fb273"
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
