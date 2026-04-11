class Voicecli < Formula
  desc "macOS native voice CLI for transcription and speech synthesis"
  homepage "https://github.com/acwilan/voicecli"
  url "https://github.com/acwilan/voicecli/releases/download/v0.2.0/voicecli-macos.tar.gz"
  sha256 "29e0deb4ed950dedd726f5cd419c2f0662d4c946b81b23e1671a42845f966135"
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
