#!/usr/bin/env bash
# Refresh the versions in README.md from each repository's latest release.
#
# A version is read, never typed. In the README it sits between two markers:
#
#   <!-- version:OWNER/REPO -->v1.2.3<!-- /version -->
#
# The version is the tag of the release GitHub calls the latest: drafts and
# prereleases do not count. If one cannot be read, README.md is left as it was.
#
# Usage:
#   scripts/versions.sh           rewrite the versions in README.md
#   scripts/versions.sh --check   print the diff and exit 1 if one is stale
#
# Needs gh, signed in, and perl. .github/workflows/versions.yml runs it every
# day with a token that reads public repositories only, so a private one gets
# no marker.

set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
readme="$root/README.md"

check=false
case "${1:-}" in
  "") ;;
  --check) check=true ;;
  -h | --help)
    sed -n '2,17p' "$0" | sed 's/^# \{0,1\}//'
    exit 0
    ;;
  *)
    echo "versions.sh: unknown argument '$1' (try --help)" >&2
    exit 2
    ;;
esac

for tool in gh perl; do
  command -v "$tool" >/dev/null || {
    echo "versions.sh: $tool is not installed" >&2
    exit 2
  }
done

markers="$(grep -oE '<!-- version:[^ ]+ -->' "$readme" | sort -u || true)"
if [[ -z "$markers" ]]; then
  echo "versions.sh: no version markers in README.md" >&2
  exit 1
fi

work="$(mktemp)"
trap 'rm -f "$work"' EXIT
cp "$readme" "$work"

while IFS= read -r marker; do
  repo="${marker#<!-- version:}"
  repo="${repo% -->}"

  if ! tag="$(gh api "repos/$repo/releases/latest" --jq .tag_name </dev/null)"; then
    echo "versions.sh: the latest release of $repo cannot be read" >&2
    exit 1
  fi
  # The tag goes into the page as it is, so it has to look like a version.
  if [[ ! "$tag" =~ ^v?[0-9]+(\.[0-9]+)+(-[0-9A-Za-z.]+)?$ ]]; then
    echo "versions.sh: the latest release of $repo is not a version: '$tag'" >&2
    exit 1
  fi
  printf '%-36s %s\n' "$repo" "$tag"

  MARKER="$marker" TAG="$tag" perl -i -pe \
    's/(\Q$ENV{MARKER}\E).*?(<!-- \/version -->)/$1$ENV{TAG}$2/g' "$work"
done <<<"$markers"

if $check; then
  if diff -u "$readme" "$work"; then
    echo "versions.sh: every version is current"
  else
    echo "versions.sh: README.md has stale versions; run scripts/versions.sh" >&2
    exit 1
  fi
elif cmp -s "$readme" "$work"; then
  echo "versions.sh: every version is current"
else
  cp "$work" "$readme"
  echo "versions.sh: README.md updated"
fi
