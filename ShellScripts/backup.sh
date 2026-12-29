#!/usr/bin/env bash
# Author: Saksham Bhardwaj
set -eu
dest="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$dest"
stamp=$(date +%F_%H-%M-%S)
log() { printf '%s %s\n' "$stamp" "$1" >> "$dest/backup.log"; }
fail() { echo "$1" >&2; log "FAILED $1"; exit 1; }
[[ $# == 1 ]] || fail "Usage: ./backup.sh <folder>"
[[ -d $1 ]] || fail "Error: folder does not exist: $1"
src=$(realpath -- "$1")
[[ "$dest/" != "$src/"* && "$src" != / ]] || fail "Error: backup destination is inside source"
file="$dest/backup_$stamp.tar.gz"
temp=$(mktemp "$dest/.archive.XXXXXX")
trap 'rm -f "$temp"' EXIT
tar -czf "$temp" -C "$(dirname "$src")" -- "$(basename "$src")" || fail "Error: compression failed"
ln "$temp" "$file" || fail "Error: cannot save backup, retry in one second"
result="Backup created: $(basename "$file") ($(du -h "$file" | cut -f1))"
log "SUCCESS $result"
echo "$result"
