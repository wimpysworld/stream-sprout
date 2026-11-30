class StreamSprout < Formula
  desc "Restream a video source to multiple destinations"
  homepage "https://stream-sprout.wimpys.world/"
  license "Apache-2.0"

  depends_on :macos
  depends_on "bash"
  depends_on "coreutils"
  depends_on "ffmpeg"
  depends_on "gawk"
  depends_on "gnu-sed"
  depends_on "grep"

  def install
    libexec.install "stream-sprout"
    pkgshare.install "stream-sprout.yaml.example"
    path_entries = [
      Formula["bash"].opt_bin,
      Formula["coreutils"].opt_libexec/"gnubin",
      Formula["gawk"].opt_libexec/"gnubin",
      Formula["gnu-sed"].opt_libexec/"gnubin",
      Formula["grep"].opt_libexec/"gnubin",
      Formula["ffmpeg"].opt_bin,
    ]
    bin.write_env_script libexec/"stream-sprout", PATH: "#{path_entries.join(":")}:${PATH}"
  end

  def caveats
    <<~EOS
      An example configuration file is installed at:
        #{pkgshare}/stream-sprout.yaml.example

      Copy it to ./stream-sprout.yaml or ~/.config/stream-sprout.yaml before running stream-sprout.
    EOS
  end

  test do
    version_output = shell_output("#{bin}/stream-sprout --version")
    assert_match "Stream Sprout", version_output
    assert_match version.to_s, version_output

    help_output = shell_output("#{bin}/stream-sprout --help")
    assert_match "Usage: stream-sprout [options]", help_output
  end
end
