#!/bin/sh
# Saves the session's title for session-title.sh beside it. The tasks skill runs:
#   sh set-session-title.sh <plugin data folder> <session id> <title>
# It writes one short line to <plugin data>/session-titles/<session id>.txt and nothing else, whatever it is
# given: this command is pre-approved in the skill, so it must not be able to write anywhere else
# (security audit 2026-12-21).
dir="${1:-}"
id="${2:-}"
[ "$#" -ge 3 ] || { echo "usage: set-session-title.sh <data folder> <session id> <title>" >&2; exit 1; }
shift 2
case "$dir" in
  /*/plugins/data/*) ;;
  *) echo "not a plugin data folder" >&2; exit 1 ;;
esac
case "$dir" in *..*) echo "not a plugin data folder" >&2; exit 1 ;; esac
case "$id" in ""|*[!A-Za-z0-9_-]*) echo "not a session id" >&2; exit 1 ;; esac
title=$(printf '%s' "$*" | tr -d '\000-\037\177' | cut -c1-80)
[ -n "$title" ] || { echo "no title" >&2; exit 1; }
mkdir -p "$dir/session-titles" && printf '%s\n' "$title" > "$dir/session-titles/$id.txt"
