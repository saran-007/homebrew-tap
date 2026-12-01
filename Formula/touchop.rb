class Touchop < Formula
  desc "Touch ID-gated 1Password CLI bridge for remote VMs, containers, and AI agents"
  homepage "https://github.com/saran-007/touchop"
  url "https://github.com/saran-007/touchop/archive/refs/tags/v0.1.0.tar.gz"
  sha256 "9d1531516238f6866a7fa68ef53a4f2a443c0271bdc44f74275855d564330aba"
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
    assert_match "touchop 0.1.0", shell_output("#{bin}/touchop --version")
  end
end
