class RattleTypes < Formula
  desc "One type system for 29 languages: say in a comment what a number may be"
  homepage "https://github.com/punnerud/rattle-types"
  url "https://github.com/punnerud/rattle-types/archive/906baf827fe505742319235da4b9997c0612a4a3.tar.gz"
  version "0.3.0"
  sha256 "537e55a04859c23a105223041c9697027e81d31c80e1716cc797a0bf9510652a"
  revision 20
  license "Apache-2.0"
  head "https://github.com/punnerud/rattle-types.git", branch: "main"

  depends_on "python@3.13"

  # The parsers come as ready-built wheels, which brew must leave as they are
  skip_clean "libexec"

  def install
    system Formula["python@3.13"].opt_bin/"python3.13", "-m", "venv", libexec
    system libexec/"bin/python", "-m", "pip", "install", "--quiet", "--disable-pip-version-check", buildpath
    bin.install_symlink libexec/"bin/rattle-types"
  end

  test do
    (testpath/"rattle.types").write "type Seats = 1 <= self <= 500\n"
    (testpath/"a.py").write "# rattle: (total: int, seats: Seats) -> int\ndef each(total, seats):\n    return total // seats\n"
    assert_match "ok", shell_output("#{bin}/rattle-types #{testpath}")
    (testpath/"b.py").write "# rattle: (total: int, seats: int) -> int\ndef part(total, seats):\n    return total // seats\n"
    assert_match "divisor may be 0", shell_output("#{bin}/rattle-types #{testpath}/b.py", 1)
  end
end
