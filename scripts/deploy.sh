#!/usr/bin/env bash
# Deploys one or more sites of this repository to Netlify by hand.
# Automatic builds from git are stopped in each Netlify project: every production deploy costs credits.
#
# Usage: scripts/deploy.sh [--draft] <folder>...
#   scripts/deploy.sh koko-legal            build (if needed) and publish koko-legal to production
#   scripts/deploy.sh --draft 133studio     upload a draft with its own preview URL; the live site is untouched
#
# Needs the Netlify CLI (`netlify`), logged in to the account, and Hugo for koko-legal.
set -euo pipefail

cd "$(dirname "$0")/.."

site_id() {
  case "$1" in
    koko-legal) echo 620994b9-b406-4da3-be79-af168d8a28e5 ;;
    133studio) echo ea97edf6-7c18-4cae-94fb-4d69926558e2 ;;
    koko-spaces) echo 33650708-75d3-4291-8073-e49bc5469074 ;;
    koko-brain) echo 29b51f5c-92f9-4805-a103-30aa0dc49ff2 ;;
    *) return 1 ;;
  esac
}

prod=(--prod)
if [[ "${1:-}" == "--draft" ]]; then
  prod=()
  shift
fi
if [[ $# -eq 0 ]]; then
  echo "usage: scripts/deploy.sh [--draft] <koko-legal|133studio|koko-spaces|koko-brain>..." >&2
  exit 1
fi

for site in "$@"; do
  id=$(site_id "$site") || { echo "unknown site: $site" >&2; exit 1; }
  # The deploy uploads the files on disk, so they must be what is committed.
  if [[ -n "$(git status --porcelain -- "$site")" ]]; then
    echo "$site has uncommitted changes; commit them first" >&2
    exit 1
  fi
done

for site in "$@"; do
  id=$(site_id "$site")
  dir="$site"
  if [[ "$site" == koko-legal ]]; then
    (cd koko-legal && hugo --cleanDestinationDir)
    dir=koko-legal/public
  fi
  netlify deploy "${prod[@]}" --no-build --dir "$dir" --site "$id" --message "$(git rev-parse --short HEAD)"
done
