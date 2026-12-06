#!/usr/bin/env bash
set -eu

cd "$(dirname "$0")"

if ! command -v hugo >/dev/null 2>&1; then
  printf '%s\n' "Error: Hugo is required. Install it from https://gohugo.io/installation/." >&2
  exit 1
fi

case "${1:-build}" in
  serve)
    shift
    exec hugo server -D "$@"
    ;;
  build)
    if [ "$#" -gt 0 ]; then
      shift
    fi
    hugo --minify "$@"
    for source in content/_index.md content/quality-software/*.md
    do
      case "$source" in
        */_index.md) page="public/${source#content/}"; page="${page%_index.md}index.html" ;;
        *) page="public/${source#content/}"; page="${page%.md}/index.html" ;;
      esac
      if [ ! -s "$page" ]; then
        printf 'Error: expected generated page %s\n' "$page" >&2
        exit 1
      fi
    done
    printf '%s\n' "Hugo build and required-page checks passed."
    ;;
  *)
    printf 'Usage: %s [serve|build]\n' "$0" >&2
    exit 2
    ;;
esac
