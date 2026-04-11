class Voicecli < Formula
  desc "macOS native voice CLI for transcription and speech synthesis"
  homepage "https://github.com/acwilan/voicecli"
  url "https://github.com/acwilan/voicecli/releases/download/v0.1.3/voicecli-macos.tar.gz"
  sha256 "f8c4469d92bb16b2a8a2552258925bb0266baf5eba8c94bb8e72e80d0e369e3e"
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
