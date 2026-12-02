class Touchop < Formula
  desc "Touch ID-gated 1Password CLI bridge for remote VMs, containers, and AI agents"
  homepage "https://github.com/saran-007/touchop"
  url "https://github.com/saran-007/touchop/archive/refs/tags/v0.1.1.tar.gz"
  sha256 "a4266299321e5850d4802c4f3f941d227182a1fea634b8eb520fda14c277b7b7"
  license "MIT"

  depends_on "python@3.13"

  def install
    libexec.install "touchop"
    (bin/"touchop").write <<~EOS
      #!/bin/sh
      PYTHONPATH="#{libexec}" exec "#{Formula["python@3.13"].opt_bin}/python3.13" -m touchop.cli "$@"
    EOS
    chmod 0755, bin/"touchop"
  end

  test do
    assert_match "touchop 0.1.1", shell_output("#{bin}/touchop --version")
  end
end
