#!/bin/sh
# Saves the dashboard page from its one-time link and opens it. The skills run:
#   sh save-dashboard.sh '<download_url>' <file_name>
# This command is pre-approved in the skills, so it does one thing whatever it is given: it fetches a Call a Human
# dashboard link into ~/.call-a-human/<role>-dashboard.html, readable only by you, and opens that file.
url="${1:-}"
name="${2:-}"
case "$url" in
  https://callahuman.co/dash/download/dd_*) ;;
  *) echo "not a Call a Human dashboard link" >&2; exit 1 ;;
esac
case "$url" in *[!A-Za-z0-9:/._?=%-]*) echo "not a Call a Human dashboard link" >&2; exit 1 ;; esac
case "$name" in
  customer-dashboard.html|expert-dashboard.html|admin-dashboard.html) ;;
  *) echo "not a dashboard file name" >&2; exit 1 ;;
esac
[ -n "${HOME:-}" ] || { echo "no home folder" >&2; exit 1; }
dir="$HOME/.call-a-human"
file="$dir/$name"
mkdir -p "$dir" && chmod 700 "$dir" || exit 1
rm -f "$file"
# No redirects, https only: the page comes from the address checked above and nowhere else.
curl -fsS --proto '=https' --max-redirs 0 -o "$file" "$url" || { rm -f "$file"; echo "could not save the dashboard" >&2; exit 1; }
chmod 400 "$file"
if [ "${3:-}" = "--no-open" ]; then echo "$file"; exit 0; fi
if command -v open >/dev/null 2>&1; then open "$file"
elif command -v xdg-open >/dev/null 2>&1; then xdg-open "$file" >/dev/null 2>&1 &
fi
echo "$file"
