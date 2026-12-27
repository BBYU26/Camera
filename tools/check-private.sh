#!/usr/bin/env bash
# This repository is public. Fail if a file holds something private: a name, an email address, a link to a
# private chat, document or photo album, another project, a key, or a photo. tools/check.sh runs it, so CI
# does too. It catches the obvious cases only: read every change yourself as well.
set -euo pipefail
cd "$(dirname "$0")/.."
bad=0
list=$(mktemp)
trap 'rm -f "$list"' EXIT
git ls-files -z --cached --others --exclude-standard > "$list"
[ -s "$list" ] || { echo "git listed no files, so nothing was checked"; exit 1; }

show() {   # CI logs are public too, so there only the place is printed, not the text
  if [ -n "${CI:-}" ]; then cut -d: -f1,2; else cat; fi
}
look() {   # look <what it is> <pattern> [<pattern of matches that are fine>]
  local hits code=0
  # -n1000 -r: grep's 1 (nothing found) comes back from xargs as 123; anything else is a real error.
  hits=$(while IFS= read -r -d '' f; do [ -f "$f" ] && printf '%s\0' "$f"; done < "$list" | xargs -0 -r grep -HnIoiE -e "$2" --) || code=$?
  case $code in 0|1|123) ;; *) echo "The search for $1 failed ($code)"; exit 1 ;; esac
  hits=$(printf '%s\n' "$hits" | grep -viE -e "${3:-^$}" | grep . || true)
  if [ -n "$hits" ]; then echo "PRIVATE? $1:"; printf '%s\n' "$hits" | show; bad=1; fi
}
look 'an email address' '[a-z0-9._%+-]+@[a-z0-9-]+(\.[a-z0-9-]+)*\.[a-z]{2,}' ':127560404\+bbyu26@users\.noreply\.github\.com$|:noreply@anthropic\.com$'
look 'a private chat link' 'claude\.ai/[a-z0-9/]*[_?-][a-z0-9_?=/-]+|(session|cmsg|chan)_[0-9a-z]{20,}'
look 'a private document or album' '(drive|docs|photos)\.google\.com/[a-z0-9_/?=.-]+|photos\.app\.goo\.gl/[a-z0-9]+'
look "the owner's name" 'bobb[y]([^y]|$)|bobb[y][ _.-]?yu([^.]|$)'
look 'another project' '[a-z0-9-]+\.bobb[y]yu\.me|(github\.com|repos)/bbyu26/[a-z0-9_-]+' ':camera\.bobb[y]yu\.me$|/bbyu26/camera$'
look 'a key' 'BEGIN [A-Z ]*PRIVATE KEY|sk-ant-[a-z0-9-]{8,}|gh[pousr]_[a-z0-9]{20,}|AIza[a-z0-9_-]{30,}'
names=$(tr '\0' '\n' < "$list" | grep -iE 'bobb[y]|\.(jpe?g|png|webp|gif|heic|heif|hif|avif|raf|dng|tiff?|bmp|mov|mp4|webm|pdf|xlsx?|csv|zip|pem|key)$' | grep -vx 'reference/samples/xt5-austria-pavilion-expo2025-first256k.jpg' || true)
if [ -n "$names" ]; then echo "A photo, video, document or key file, or a name in a file name:"; printf '%s\n' "$names"; bad=1; fi
[ "$bad" = 0 ] || { echo "Take these out before committing: anything pushed here is public for good."; exit 1; }
echo "nothing private found"
