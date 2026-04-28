class Voicecli < Formula
  desc "macOS native voice CLI for transcription and speech synthesis"
  homepage "https://github.com/acwilan/voicecli"
  url "https://github.com/acwilan/voicecli/releases/download/v0.3.0/voicecli-macos.tar.gz"
  sha256 "7094add01e6eb19c9adbe6f723a71d6ecd287561bd640669b5785a2ea0858f3f"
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
