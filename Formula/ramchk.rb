class Ramchk < Formula
  desc "See which apps eat your RAM and what to quit to get it back"
  homepage "https://github.com/coderhs/ramchk"
  license "MIT"

  on_macos do
    url "https://github.com/coderhs/ramchk/releases/download/v0.1.0/ramchk-0.1.0-macos-universal.tar.gz"
    sha256 "e76de4a1ee4a67366bdc67f3fc82f4747fb582d57a35fe9a41fd53761db8db61"
  end

  on_linux do
    on_intel do
      url "https://github.com/coderhs/ramchk/releases/download/v0.1.0/ramchk-0.1.0-linux-amd64.tar.gz"
      sha256 "c5affafa4614343c7d2cd671cda08522d160703c8f2b3d092fc857b1dd84198a"
    end
    on_arm do
      url "https://github.com/coderhs/ramchk/releases/download/v0.1.0/ramchk-0.1.0-linux-arm64.tar.gz"
      sha256 "1e0af52f27723d94973561df54e3118be7db1bb3b44f9407d485a74f0cfe5cdd"
    end
  end

  def install
    bin.install "ramchk"
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/ramchk --version")
  end
end
