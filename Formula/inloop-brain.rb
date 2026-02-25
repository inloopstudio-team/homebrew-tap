class InloopBrain < Formula
  desc "Command-line interface for the Inloop Brain Access Kit"
  homepage "https://inloop.studio"
  url "https://github.com/inloopstudio-team/inloop-brain/archive/refs/tags/v0.0.11.tar.gz"
  sha256 "c4ee3eb0ef499379e3d80362f0d1de6c558652d343f105699ace59e1c483aec9"
  license "Nonstandard"

  depends_on "ruby"

  def install
    ENV["GEM_HOME"] = libexec

    # Build the gem
    system "gem", "build", "inloop-brain.gemspec"

    # Install the gem
    system "gem", "install", "inloop-brain-#{version}.gem", "--no-document"

    # Install binaries
    bin.install Dir["#{libexec}/bin/*"]

    # Create wrapper scripts that set GEM_HOME
    bin.env_script_all_files(libexec/"bin", GEM_HOME: ENV["GEM_HOME"])
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/inloop-brain --version 2>&1 || true")

    # Test that the executable is available
    system "#{bin}/inloop-brain", "--help"
  end
end
