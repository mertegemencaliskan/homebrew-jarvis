class Writebrake < Formula
  desc "Shows and pauses programs that wear out your Mac's SSD"
  homepage "https://github.com/mertegemencaliskan/writebrake"
  url "https://github.com/mertegemencaliskan/writebrake/archive/refs/tags/v0.2.0.tar.gz"
  sha256 "bdee6824c075816e4effe50c59240965bd11d8b4a30a582f83229838b3202177"
  license "MIT"
  head "https://github.com/mertegemencaliskan/writebrake.git", branch: "main"

  depends_on arch: :arm64
  depends_on :macos

  def install
    bin.install "writebrake"
  end

  service do
    run ["/usr/bin/python3", opt_bin/"writebrake", "watch"]
    keep_alive true
    log_path var/"log/writebrake.log"
    error_log_path var/"log/writebrake.log"
  end

  def caveats
    <<~EOS
      Start watching, now and at every login:
        brew services start writebrake
      It only watches. To let it pause programs:
        writebrake on
    EOS
  end

  test do
    assert_equal version.to_s, shell_output("#{bin}/writebrake --version").strip
  end
end
