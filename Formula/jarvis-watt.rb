class JarvisWatt < Formula
  desc "Energy per token for local LLMs: menu-bar app and benchmark"
  homepage "https://github.com/mertegemencaliskan/jarvis-watt"
  url "https://github.com/mertegemencaliskan/jarvis-watt/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "679b9a4559b6ae09f8d78eca57bcd692014dc3e60283489ee2637b17aa24f02c"
  license "MIT"
  head "https://github.com/mertegemencaliskan/jarvis-watt.git", branch: "main"

  depends_on arch: :arm64
  depends_on :macos
  on_macos do
    depends_on macos: :ventura
  end

  def install
    system "scripts/build.sh", buildpath/"out"
    prefix.install buildpath/"out/JarvisWatt.app"
    bin.install buildpath/"out/jarvis-watt"
  end

  service do
    run [opt_prefix/"JarvisWatt.app/Contents/MacOS/JarvisWatt"]
    keep_alive crashed: true
    process_type :interactive
    log_path var/"log/jarvis-watt.log"
    error_log_path var/"log/jarvis-watt.log"
  end

  def caveats
    <<~EOS
      Show it in the menu bar now and at every login:
        brew services start jarvis-watt
      Measure this Mac:
        jarvis-watt bench
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/jarvis-watt --version").strip
  end
end
