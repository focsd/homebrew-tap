# SPDX-License-Identifier: Apache-2.0
# Copyright (c) 2026 Dausuva Labs

# Formula for a personal tap (brew tap focsd/tap && brew install backfill).
# After each PyPI release: update `url` and `sha256` from the sdist entry of pypi.org/pypi/backfill/<version>/json.
class Backfill < Formula
  include Language::Python::Virtualenv

  desc "Keeps every Claude Code and Codex session of a project in the project itself"
  homepage "https://github.com/focsd/backfill"
  url "https://files.pythonhosted.org/packages/60/54/2dc477fb7b9a4fb35080e84274a6e1949deb643879ebdf1309585f0a1738/backfill-0.4.0.tar.gz"
  sha256 "61989745fa6a565380a76338690543316fcaa87e1a9a772ef9465c9c7e483e64"
  license "Apache-2.0"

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
