#!/usr/bin/env bash
# Local and CI checks for the repo's executable conventions.
set -euo pipefail
cd "$(dirname "$0")/.."

echo "== shell syntax"
for script in scripts/*.sh; do
  bash -n "$script"
done

echo "== whitespace"
git diff --check

echo "== swift-format"
xcrun swift-format lint --configuration .swift-format --recursive \
  GPhotosKit GPhotosSync GPhotosSyncMac ShareExtension MacShareExtension \
  PhotosUploadExtension BackupWidgets MacWidgets Widgets Tests

echo "== markdown links"
fail=0
while IFS= read -r doc; do
  while IFS= read -r link; do
    case "$link" in
      http://* | https://* | mailto:* | "") continue ;;
    esac
    link="${link%%#*}"
    [[ -z "$link" ]] && continue
    if [[ ! -e "$(dirname "$doc")/$link" ]]; then
      echo "missing link target: $doc -> $link" >&2
      fail=1
    fi
  done < <(grep -oE '\]\([^)#]+|src="[^"]+' "$doc" | sed -e 's/^](//' -e 's/^src="//')
done < <(git ls-files '*.md')
((fail == 0))

echo "== project generation"
if command -v xcodegen >/dev/null; then
  xcodegen generate >/dev/null
else
  echo "xcodegen not installed; skipping" >&2
fi

echo "all checks passed"
