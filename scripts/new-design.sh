#!/usr/bin/env bash
# Create a new design page from the template and add it to the site navigation.
# Usage: scripts/new-design.sh "Notification system"
set -euo pipefail

if [ $# -eq 0 ]; then
  echo 'Usage: scripts/new-design.sh "Design name"'
  exit 1
fi

title="$*"
slug=$(printf '%s' "$title" | tr '[:upper:]' '[:lower:]' | sed -E 's/[^a-z0-9]+/-/g; s/^-+//; s/-+$//')
root="$(cd "$(dirname "$0")/.." && pwd)"
template="$root/docs/playbook/design-template.md"
target="$root/docs/designs/$slug.md"

if [ -e "$target" ]; then
  echo "Already exists: docs/designs/$slug.md"
  exit 1
fi

today=$(date +%Y-%m-%d)
esc_title=$(printf '%s' "$title" | sed -e 's/[\/&\\]/\\&/g')

# Fill in the title, date and tags, and point playbook links at their real location.
# (The template itself is untagged so it stays off the Tags page.)
sed -e "s/{{TITLE}}/$esc_title/g" \
    -e "s/{{DATE}}/$today/g" \
    -e 's/^tags: \[\].*$/tags: [system-design]/' \
    -e 's#](estimation-cheatsheet.md)#](../playbook/estimation-cheatsheet.md)#g' \
    -e 's#](architect-review-checklist.md)#](../playbook/architect-review-checklist.md)#g' \
    "$template" > "$target"

# Add the page to mkdocs.yml, after the last existing design.
awk -v entry="      - \"$title\": designs/$slug.md" '
  { lines[NR] = $0 }
  /- designs\/index\.md/ { idx = NR }
  /designs\/[^ ]+\.md/ && !/designs\/index\.md/ { last = NR }
  END {
    if (!last) last = idx
    for (i = 1; i <= NR; i++) { print lines[i]; if (i == last) print entry }
  }' "$root/mkdocs.yml" > "$root/mkdocs.yml.tmp"
mv "$root/mkdocs.yml.tmp" "$root/mkdocs.yml"

echo "Created docs/designs/$slug.md and added it to the site navigation."
echo "Next: update its row in docs/designs/index.md."
