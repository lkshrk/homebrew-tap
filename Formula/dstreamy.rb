class Dstreamy < Formula
  desc "Stream a window or display to a Discord voice channel"
  homepage "https://github.com/lkshrk/d-streamy"
  version "2.0.5"

  if Hardware::CPU.arm?
    url "https://github.com/lkshrk/d-streamy/releases/download/v#{version}/dstreamy-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "12357b11b9b8e27e621d24fb3dcd0e28762649bc1cbe38549bde18c50529ffa9"
  else
    url "https://github.com/lkshrk/d-streamy/releases/download/v#{version}/dstreamy-#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "3affacefbe47d1f3bc5125ffce31fb8b43a106db3a7c517ed4e482238f6111eb"
  end

  depends_on macos: :sonoma

  def install
    bin.install "dstreamy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dstreamy --version")
  end
end
