class Padrig < Formula
  desc "Deterministic virtual gamepad test lab for macOS and Linux"
  homepage "https://github.com/xtr-hub/padrig"
  url "https://github.com/xtr-hub/padrig/releases/download/v0.2.0/padrig-0.2.0-source.tar.gz"
  sha256 "dec0c8e3a2032fe3457a3c83e70fb59668e871861d977b00df0d311f4390b686"
  license "MIT"
  head "https://github.com/xtr-hub/padrig.git", branch: "main"

  def install
    system "make"
    system "make", "install", "PREFIX=#{prefix}"
  end

  test do
    assert_match "padrig 0.2.0", shell_output("#{bin}/padrig version")
    (testpath/"smoke.jsonl").write <<~JSONL
      {"t":0,"op":"connect","index":0}
      {"t":0.1,"op":"press","button":"A"}
      {"t":0.2,"op":"release","button":"A"}
      {"t":0.3,"op":"disconnect","index":0}
    JSONL
    system bin/"padrig", "validate", "--scenario", testpath/"smoke.jsonl", "--quiet"
    system bin/"padrig", "play", "--scenario", testpath/"smoke.jsonl", "--backend", "jsonl", "--quiet"
  end
end
