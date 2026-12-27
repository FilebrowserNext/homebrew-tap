class Filebrowser < Formula
  desc "Modern, secure, and self-hosted web-based file manager"
  homepage "https://github.com/FilebrowserNext/filebrowserNEXT"
  version "3.0.9-next"
  revision 2
  license :cannot_represent

  on_macos do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-amd64.tar.gz"
      sha256 "caaba71458ae650dfcbb5434411cbea6db0e787e7c4659ce3def2c600f0dab90"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-darwin-arm64.tar.gz"
      sha256 "06b005394c4d4ffdd468791334fab02970e2880e618ad35cb7690293d572ea97"
    end
  end

  on_linux do
    if Hardware::CPU.intel?
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-amd64.tar.gz"
      sha256 "fe71df4378cfbf7fcecaf014271578330232fe2ef5d2c197471f647f0758ea83"
    else
      url "https://github.com/FilebrowserNext/filebrowserNEXT/releases/download/v#{version}/filebrowser-linux-arm64.tar.gz"
      sha256 "966795ad8fbd6c9dcaea5ce1db93dfdd6a49df38b7fba86a4bf9289035968dc5"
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
