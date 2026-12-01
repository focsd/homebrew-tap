# Formula for a personal tap (brew tap focsd/tap && brew install backfill).
# After each PyPI release: update `url` and `sha256` from https://pypi.org/pypi/backfill/<version>/json (the sdist entry).
class Backfill < Formula
  include Language::Python::Virtualenv

  desc "Keeps every Claude Code and Codex session of a project in the project itself"
  homepage "https://github.com/focsd/backfill"
  url "https://files.pythonhosted.org/packages/15/d9/06b2d7d679a34503bfb735dcd75776ffb4d34b27d96aad7d4d7abf20559e/backfill-0.3.0.tar.gz"
  sha256 "ba31ea3b99fa62a1b68cf8e7b1c7d7848a6fd71ba3c3989dff1006915fc04c3a"
  license "MIT"

  depends_on "python@3.13"

  def install
    virtualenv_install_with_resources
  end

  def caveats
    <<~EOS
      backfill does nothing until it is installed into your agents. Run once:

        backfill install

      Then check anytime with `backfill status` or `backfill doctor`.
      After `brew upgrade backfill`, run `backfill install` again to refresh the hooks' copy.
    EOS
  end

  test do
    assert_match version.to_s, shell_output("#{bin}/backfill version")
    system bin/"backfill", "install", "--dry-run", "--agent", "claude"
  end
end
