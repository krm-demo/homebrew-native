#!/usr/bin/env bash
# The checks of one system before publishing: "brew install" of the new formula from a local tap, the same
# "brew install <tap>/th-tool" as users do, then "brew test" and the version. Used by .github/workflows/test.yml.
#   scripts/test-formula.sh <version> <th-tool.rb>
set -euo pipefail
VERSION=$1; FORMULA=$2
export HOMEBREW_NO_AUTO_UPDATE=1 HOMEBREW_NO_ENV_HINTS=1
[ "$(uname -s)" = Linux ] && eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
brew tap-new --no-git krm-demo/check
cp "$FORMULA" "$(brew --repository krm-demo/check)/Formula/th-tool.rb"
brew install krm-demo/check/th-tool
brew test krm-demo/check/th-tool
th-tool --version
th-tool --version | head -1 | grep -F "th-tool $VERSION"
