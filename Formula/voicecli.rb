class Voicecli < Formula
  desc "macOS native voice CLI for transcription and speech synthesis"
  homepage "https://github.com/acwilan/voicecli"
  url "https://github.com/acwilan/voicecli/releases/download/v0.1.2/voicecli-macos.tar.gz"
  sha256 "b6ed6e768733f0f2ce40f9f335de64dca56013143ed00bdf5b1e64387f124ad3"
  license "MIT"

  depends_on :macos

  def install
    bin.install "voicecli"
  end

  test do
    assert_match "Usage:", shell_output("#{bin}/voicecli --help 2>&1 || true")
    system "#{bin}/voicecli", "voices"
  end
end
