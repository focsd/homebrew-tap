# Formula for a personal tap (brew tap focsd/tap && brew install backfill).
# After each PyPI release: update `url` and `sha256` (scripts/release-notes in the README describes the steps).
class Backfill < Formula
  include Language::Python::Virtualenv

  desc "Keeps every Claude Code and Codex session of a project in the project itself"
  homepage "https://pypi.org/project/backfill/"
  url "https://files.pythonhosted.org/packages/source/b/backfill/backfill-0.2.0.tar.gz"
  sha256 "REPLACE_WITH_SHA256_OF_THE_SDIST"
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
