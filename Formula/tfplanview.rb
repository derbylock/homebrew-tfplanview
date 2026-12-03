class Tfplanview < Formula
  desc "macOS GUI for terraform plan with resource tree and side-by-side diff"
  homepage "https://github.com/derbylock/tfplanview"
  url "https://github.com/derbylock/tfplanview/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "c636880255135cd7b57bcc02da4730a4b32612a5e2833949837dd8eec54e40cb"
  license "MIT"
  head "https://github.com/derbylock/tfplanview.git", branch: "main"

  livecheck do
    url :stable
    strategy :github_latest
  end

  # Built with the system Swift toolchain: needs Xcode or the
  # Command Line Tools on macOS (SwiftUI links against the macOS SDK).
  def install
    system "swift", "build", "-c", "release", "--disable-sandbox",
           "--scratch-path", buildpath/".build",
           "--cache-path", buildpath/".spm-cache"
    bin.install buildpath/".build/release/tfplanview"
  end

  def caveats
    <<~EOS
      Built with the system Swift toolchain (Xcode or the Command Line
      Tools). tfplanview drives any terraform-compatible CLI (terraform,
      tofu, ...); it must be installed separately, or passed via --tf /
      ~/.config/tfplanview.yaml.
      Run it inside a terraform folder: tfplanview
    EOS
  end

  test do
    assert_match "USAGE", shell_output("#{bin}/tfplanview --help")
  end
end
