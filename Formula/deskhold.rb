class Deskhold < Formula
  desc "Save and restore macOS window layouts across monitors and desktops (Spaces)"
  homepage "https://github.com/lishdev/deskhold"
  url "https://github.com/lishdev/deskhold/archive/8e7169a63ceb16029932b6915b57d1bace8b36af.tar.gz"
  version "2026.12.07"
  sha256 "5aed0c3ae1e6dd1d47912a0931210fea16ea04280fd17909bf853c70fe6e7ebc"
  license "MIT"
  head "https://github.com/lishdev/deskhold.git", branch: "main"

  depends_on :macos

  def install
    system "make", "install", "PREFIX=#{prefix}"
  end

  def caveats
    <<~EOS
      deskhold needs Accessibility permission for the terminal app that runs it:
        System Settings > Privacy & Security > Accessibility
      Optional: `brew install displayplacer` to also save and restore the monitor arrangement.
    EOS
  end

  test do
    assert_match "deskhold save", shell_output("#{bin}/deskhold help")
    assert_predicate libexec/"deskhold/deskhold-spaces", :executable?
  end
end
