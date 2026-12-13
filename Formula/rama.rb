class Rama < Formula
  desc "Move and transform network packets"
  homepage "https://ramaproxy.org"
  url "https://github.com/plabayo/rama/releases/download/rama-0.5.0/rama.aarch64-apple-darwin.tar.xz"
  sha256 "4975b9b5f461be5b375fa47047ef750d2a6a317236854e53374eac8a3ae3bd35"
  license "MIT"

  livecheck do
    url "https://github.com/plabayo/rama/releases"
    regex(%r{href=.*?/releases/tag/rama[._-]v?(\d+(?:\.\d+)+)["' >]}i)
  end

  depends_on :macos

  resource "rama-intel" do
    on_intel do
      url "https://github.com/plabayo/rama/releases/download/rama-0.5.0/rama.x86_64-apple-darwin.tar.xz"
      sha256 "8ee12e2704cf958c9299f2292a57769098a259046c41690701b8fe7a8affce8e"
    end
  end

  def install
    if Hardware::CPU.intel?
      resource("rama-intel").stage { bin.install "rama" }
      return
    end

    bin.install "rama"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/rama --version")
  end
end
