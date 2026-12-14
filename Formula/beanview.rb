class Beanview < Formula
  desc "Native macOS folder browser for images and videos"
  homepage "https://github.com/leizha/beanview"
  url "https://github.com/leizha/beanview/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "7d3f1044a672ed972b11c0bc03f973a6a5370159e78c450b2345cf4718da8ff1"
  license "GPL-3.0-only"

  depends_on macos: :sonoma
  depends_on "ffmpeg"

  def install
    # Match the compiler to Homebrew’s SDK when both Xcode and the CLT are installed.
    if ENV["HOMEBREW_SDKROOT"]&.include?("/CommandLineTools/")
      ENV["DEVELOPER_DIR"] = "/Library/Developer/CommandLineTools"
    end
    swift_version = Utils.safe_popen_read("swift", "--version")
    odie "Beanview needs Swift 6 or later. Update your Xcode Command Line Tools." if swift_version[/Swift version (\d+)/i, 1].to_i < 6

    system "./build.sh", "--disable-sandbox"
    libexec.install ".build/Beanview.app"
    bin.install "Scripts/beanview"
  end

  def caveats
    <<~EOS
      Run beanview or beanview ~/Pictures.
      To show Beanview in Finder's Applications folder for your account:
        mkdir -p ~/Applications
        ln -s "#{opt_libexec}/Beanview.app" ~/Applications/Beanview.app
    EOS
  end

  test do
    assert_match "Usage: beanview", shell_output("#{bin}/beanview --help")
    system "/usr/bin/codesign", "--verify", "--strict", libexec/"Beanview.app"
    assert_equal version.to_s, shell_output("/usr/bin/plutil -extract CFBundleShortVersionString raw #{libexec}/Beanview.app/Contents/Info.plist").strip
  end
end
