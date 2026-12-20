#!/bin/sh
# Names the session after the task picked in it (TG 2026-12-20: keeps an expert's sessions organized).
# The tasks skill writes the title to <plugin data>/session-titles/<session id>.txt when a task is picked; on the
# next prompt this hook hands it to Claude Code as the session title, once, then removes the file. Anything
# missing or unreadable: it does nothing.
dir="${CLAUDE_PLUGIN_DATA:-}"
[ -n "$dir" ] || exit 0
input=$(cat)
id=$(printf '%s' "$input" | sed -n 's/.*"session_id"[[:space:]]*:[[:space:]]*"\([A-Za-z0-9_-]*\)".*/\1/p' | head -n 1)
[ -n "$id" ] || exit 0
file="$dir/session-titles/$id.txt"
[ -f "$file" ] || exit 0
title=$(head -n 1 "$file" | cut -c1-200 | sed 's/\\/\\\\/g; s/"/\\"/g' | tr -d '\000-\037')
rm -f "$file"
[ -n "$title" ] || exit 0
printf '{"hookSpecificOutput":{"hookEventName":"UserPromptSubmit","sessionTitle":"%s"}}\n' "$title"
