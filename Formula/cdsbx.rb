class Cdsbx < Formula
  desc "Linux microVM sandboxes on Apple's Virtualization framework"
  homepage "https://github.com/qxsch/ContainerDesktop"
  url "https://github.com/qxsch/ContainerDesktop/releases/download/v0.24.1/cdsbx-0.24.1-macos-arm64.tar.gz"
  sha256 "35bcc8b0ee925b0d6fee3ff8406fa16d92803fbf0f8416cad77f29a5e2bc1310"
  license "Apache-2.0"

  livecheck do
    url :stable
    strategy :github_latest
  end

  depends_on arch: :arm64
  depends_on macos: :sonoma

  def install
    # cdsbx finds its runtime next to its executable, so both stay together in libexec.
    libexec.install "cdsbx", "cdsbx-runtime"
    bin.write_exec_script libexec/"cdsbx"
    prefix.install "licenses"
  end

  def caveats
    <<~EOS
      Sandboxes, templates and keys live in ~/Library/Application Support/cdsbx (or $CDSBX_HOME).
      Check the runtime with: cdsbx doctor
    EOS
  end

  test do
    assert_match "Virtualization framework", shell_output("#{bin}/cdsbx --help")
  end
end
