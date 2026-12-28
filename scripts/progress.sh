#!/usr/bin/env bash
# Refresh the progress bars in README.md from each repository's milestones.
#
# A bar is computed, never typed. In the README it sits between two markers:
#
#   <!-- progress:OWNER/REPO -->`▓▓▓▓░░░░░░` ~40%<!-- /progress -->
#   <!-- progress:OWNER/REPO skip=REGEX -->...<!-- /progress -->
#
# Progress is the share of closed issues across the repository's milestones,
# open and closed. Pull requests are not counted: the REST milestone counters
# include them, so the counts come from GraphQL. skip= leaves out milestones
# whose title matches REGEX (a jq regex), such as a milestone that only
# collects unscheduled ideas or work after a release.
# The percentage is rounded to the nearest 5, and only a repository with
# nothing open reads 100%.
#
# Usage:
#   scripts/progress.sh           rewrite the bars in README.md
#   scripts/progress.sh --check   print the diff and exit 1 if a bar is stale
#
# Needs gh, signed in with read access to every repository named, and jq.
# Private repositories are read with the signed-in account, so this runs
# locally rather than in CI.

set -euo pipefail

root="$(cd "$(dirname "$0")/.." && pwd)"
readme="$root/README.md"

check=false
case "${1:-}" in
  "") ;;
  --check) check=true ;;
  -h | --help)
    sed -n '2,23p' "$0" | sed 's/^# \{0,1\}//'
    exit 0
    ;;
  *)
    echo "progress.sh: unknown argument '$1' (try --help)" >&2
    exit 2
    ;;
esac

for tool in gh jq perl; do
  command -v "$tool" >/dev/null || {
    echo "progress.sh: $tool is not installed" >&2
    exit 2
  }
done

# bar PERCENT -> ten cells, one per 10%
bar() {
  local filled=$(($1 / 10)) out="" i
  for ((i = 0; i < 10; i++)); do
    if ((i < filled)); then out+="▓"; else out+="░"; fi
  done
  printf '%s' "$out"
}

markers="$(grep -oE '<!-- progress:[^ ]+( skip=[^ ]+)? -->' "$readme" || true)"
if [[ -z "$markers" ]]; then
  echo "progress.sh: no progress markers in README.md" >&2
  exit 1
fi

work="$(mktemp)"
trap 'rm -f "$work"' EXIT
cp "$readme" "$work"

while IFS= read -r marker; do
  spec="${marker#<!-- progress:}"
  spec="${spec% -->}"
  repo="${spec%% *}"
  skip=""
  [[ "$spec" == *" skip="* ]] && skip="${spec#* skip=}"

  # shellcheck disable=SC2016 # $owner and $name are GraphQL variables
  counts="$(gh api graphql -F owner="${repo%%/*}" -F name="${repo#*/}" -f query='
      query($owner: String!, $name: String!) {
        repository(owner: $owner, name: $name) {
          milestones(first: 100) {
            nodes {
              title
              closed: issues(states: CLOSED) { totalCount }
              all: issues { totalCount }
            }
          }
        }
      }' </dev/null |
    jq -r --arg skip "$skip" '
      [ .data.repository.milestones.nodes[]
        | select($skip == "" or (.title | test($skip) | not)) ]
      | "\(map(.closed.totalCount) | add // 0) \(map(.all.totalCount) | add // 0)"')"
  closed="${counts% *}"
  total="${counts#* }"

  if ((total == 0)); then
    echo "progress.sh: $repo has no issues in its milestones" >&2
    exit 1
  fi

  fifths=$(((closed * 20 + total / 2) / total)) # closed/total in 5% steps, rounded
  pct=$((fifths * 5))
  if ((closed < total && pct == 100)); then pct=95; fi

  if ((pct == 100)); then
    cell="\`$(bar 100)\` 100%"
  else
    cell="\`$(bar "$pct")\` ~${pct}%"
  fi
  printf '%-36s %4s/%-4s %s\n' "$repo" "$closed" "$total" "$cell"

  MARKER="$marker" CELL="$cell" perl -i -pe \
    's/(\Q$ENV{MARKER}\E).*?(<!-- \/progress -->)/$1$ENV{CELL}$2/g' "$work"
done <<<"$markers"

if $check; then
  if diff -u "$readme" "$work"; then
    echo "progress.sh: every bar is current"
  else
    echo "progress.sh: README.md has stale bars; run scripts/progress.sh" >&2
    exit 1
  fi
elif cmp -s "$readme" "$work"; then
  echo "progress.sh: every bar is current"
else
  cp "$work" "$readme"
  echo "progress.sh: README.md updated"
fi
