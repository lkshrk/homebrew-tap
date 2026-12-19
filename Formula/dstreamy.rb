class Dstreamy < Formula
  desc "Stream a window or display to a Discord voice channel"
  homepage "https://github.com/lkshrk/d-streamy"
  version "2.0.4"

  if Hardware::CPU.arm?
    url "https://github.com/lkshrk/d-streamy/releases/download/v#{version}/dstreamy-#{version}-aarch64-apple-darwin.tar.gz"
    sha256 "17ea1c7369329737433527cb4146e514ae8d8313f88caa2b92a343d15de8aae3"
  else
    url "https://github.com/lkshrk/d-streamy/releases/download/v#{version}/dstreamy-#{version}-x86_64-apple-darwin.tar.gz"
    sha256 "4fed86899380d37b1c8d79c74a1ddfa3a30d89f96ecb8dbc449e945b72e2b35c"
  end

  depends_on macos: :sonoma

  def install
    bin.install "dstreamy"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/dstreamy --version")
  end
end
