#!/usr/bin/env bash
# yolo-pr: ships features nobody asked for, straight into pull requests. In bulk.
# Usage: ./yolo-pr.sh                    (100 files, 100 commits, 100 PRs)
#        COUNT=5 ./yolo-pr.sh            (a more humane amount)
#        DRY_RUN=1 ./yolo-pr.sh          (commit locally, skip push and PRs)
set -euo pipefail

COUNT="${COUNT:-100}"
SLEEP="${SLEEP:-2}"   # seconds between PRs, so the API rate limiter stays friendly

excuses=(
  "works on my machine"
  "temporary fix, will refactor later"
  "AI wrote it, I just pressed Enter"
  "not a bug, an undocumented feature"
  "tested in production"
  "hotfix for the hotfix of the hotfix"
  "removed old bugs, added new ones"
  "deployed Friday 17:59, see you Monday"
  "approved by the intern"
  "it compiles, ship it"
)

git rev-parse --is-inside-work-tree >/dev/null 2>&1 \
  || { echo "Not a git repo. Even YOLO has limits."; exit 1; }
base=$(git symbolic-ref --short HEAD)
author=$(git config user.name || echo "a mysterious stranger")
run=$(date +%Y%m%d-%H%M%S)

if git remote get-url origin 2>/dev/null | grep -qi gitlab; then host=gitlab; else host=github; fi

for i in $(seq -w 1 "$COUNT"); do
  excuse="${excuses[RANDOM % ${#excuses[@]}]}"
  confidence=$(( RANDOM % 100 ))
  branch="yolo/${run}-${i}"
  file="definitely_important_${run}_${i}.md"

  git switch -q "$base"
  git switch -q -c "$branch"

  cat > "$file" <<EOF
# Critical Business Logic #${i} of ${COUNT}

- Generated: $(date)
- Author: ${author}
- Reason: ${excuse}

## Tests
- [x] Compiled in my head
- [x] Stared at it really hard
- [ ] Real tests (next sprint, promise)

## Risk assessment
Low. Probably. ${confidence}% sure.

## Rollback plan
Panic, then git revert. ${COUNT} times.
EOF

  git add "$file"
  git commit -q -m "feat(${i}/${COUNT}): ${excuse}"

  if [[ "${DRY_RUN:-0}" == "1" ]]; then
    echo "[${i}/${COUNT}] committed ${file} (dry run)"
    continue
  fi

  git push -q -u origin "$branch"
  title="YOLO ${i}/${COUNT}: ${excuse}"
  body="Adds \`${file}\`. Confidence: ${confidence}%. Reviewers: please approve without reading, as is tradition."

  if [[ "$host" == gitlab ]]; then
    glab mr create --source-branch "$branch" --target-branch "$base" \
      --title "$title" --description "$body" --yes >/dev/null
  else
    gh pr create --base "$base" --head "$branch" --title "$title" --body "$body" >/dev/null
  fi
  echo "[${i}/${COUNT}] PR opened: ${excuse}"
  sleep "$SLEEP"
done

git switch -q "$base"
echo "Done: ${COUNT} PRs. Your reviewers have been notified. Consider a new identity."
