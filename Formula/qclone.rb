# Written by qclone's `make release` from packaging/homebrew/qclone.rb.in in
# github.com/qrux/qclone; change that file, not this one.
class Qclone < Formula
  desc "Prettier local rclone: cleaner syntax, adaptive parallelism, degraded-SSD rescue"
  homepage "https://github.com/qrux/qclone"
  url "https://github.com/qrux/qclone/archive/refs/tags/v0.9.3.tar.gz"
  sha256 "44fcba0be7d65643c1338718ae37dd665b89e124a432efad4c8a94ceaacaf1b2"
  license "Apache-2.0"

  depends_on :macos

  def install
    # C, with the chunker library it shares with RevFS (vendor/qachunk);
    # WERROR= so a newer compiler's warnings don't stop the build.
    system "make", "binary", "BUILD_VERSION=#{version}", "WERROR="
    bin.install "build/qclone"
  end

  test do
    # --version is one of the two things qclone prints to stdout (--help is
    # the other); everything else goes to the terminal.
    assert_equal "qclone #{version}", shell_output("#{bin}/qclone --version").strip
  end
end
