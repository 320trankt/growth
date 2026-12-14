#!/usr/bin/env bash
# Create a note from a template.
# Usage: scripts/new.sh <module|concept|project|decision|story|cert|weekly|quarterly> <slug> ["Title"]
set -euo pipefail
cd "$(dirname "$0")/.."

type="${1:-}"; slug="${2:-}"
if [[ -z "$type" || -z "$slug" ]]; then
  sed -n '2,3p' "$0" | sed 's/^# //'; exit 1
fi
if [[ ! "$slug" =~ ^[a-z0-9][a-z0-9-]*$ ]]; then
  echo "slug must be lowercase-kebab-case: $slug" >&2; exit 1
fi
title="${3:-$(echo "$slug" | sed -E 's/-/ /g; s/^(.)/\U\1/')}"
today="$(date +%F)"

fill() { # template dest
  if [[ -e "$2" ]]; then echo "exists: $2" >&2; exit 1; fi
  mkdir -p "$(dirname "$2")"
  sed -e "s/{{title}}/${title//\//\\/}/g" -e "s/YYYY-MM-DD/$today/" "$1" > "$2"
  echo "created $2"
}

case "$type" in
  module)
    n=$(find learning/modules -name '[0-9][0-9]-*.md' | wc -l)
    fill templates/module.md "learning/modules/$(printf '%02d' $((n+1)))-$slug.md" ;;
  concept)   fill templates/concept.md "learning/concepts/$slug.md" ;;
  cert)      fill templates/cert.md "learning/certs/$slug.md" ;;
  story)     fill templates/story.md "career/stories/$slug.md" ;;
  weekly)    fill templates/weekly-review.md "career/reviews/${today:0:4}/$today-weekly.md" ;;
  quarterly) fill templates/quarterly-review.md "career/reviews/${today:0:4}/$slug.md" ;;
  decision)
    n=$(find decisions -name '[0-9][0-9][0-9][0-9]-*.md' | wc -l)
    fill templates/decision.md "decisions/$(printf '%04d' $((n+1)))-$slug.md" ;;
  project)
    fill templates/project.md "projects/$slug/README.md"
    fill templates/project-notes.md "projects/$slug/notes.md"
    mkdir -p "projects/$slug/decisions" && touch "projects/$slug/decisions/.gitkeep"
    echo "Add a row for $slug to projects/README.md" ;;
  *) echo "unknown type: $type" >&2; exit 1 ;;
esac
