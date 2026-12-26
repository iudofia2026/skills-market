#!/bin/sh
# Looks for private things in a folder you are about to share.
# Use: sh scan.sh FOLDER [WORDFILE]    WORDFILE has one private word or name per line.
# It only reads. It prints the file name, the line and the kind, never the line itself.
# Ends with 0 = nothing found, 1 = look at the list, 2 = NOT RUN.

not_run() { echo "NOT RUN: $1. Nothing was checked."; exit 2; }

[ -n "$1" ] || not_run "no folder given"
[ -d "$1" ] || not_run "that is not a folder"
words="$2"
if [ -n "$words" ]; then
  [ -r "$words" ] || not_run "cannot read the word file"
  grep -q '[^[:space:]]' "$words" || not_run "the word file is empty"
  words=$(cd "$(dirname "$words")" && pwd -P)/$(basename "$words")
fi
cd "$1" || not_run "cannot open the folder"
case "$words" in "$(pwd -P)"/*) not_run "the word file is inside the folder you want to share. Move it out" ;; esac

LC_ALL=C; export LC_ALL
out=$(mktemp) && list=$(mktemp) && clean=$(mktemp) || not_run "cannot make a temporary file"
trap ': > "$out"; : > "$list"; : > "$clean"' EXIT

# One private word per line, no blank lines, no Windows line ends.
[ -n "$words" ] && tr -d '\r' < "$words" | sed 's/^[[:space:]]*//;s/[[:space:]]*$//' | grep . > "$clean"

look() { # kind, pattern, file
  grep -nEi -e "$2" "$3" 2>/dev/null | cut -d: -f1 | while read -r n; do echo "FOUND  $1  $3:$n"; done >> "$out"
}

find . -name .git -prune -print | while IFS= read -r d; do echo "FOUND  old-history  $d (remembers every past version)"; done >> "$out"
find . -type l -print | while IFS= read -r f; do echo "COULD NOT CHECK  $f (a shortcut to another file)"; done >> "$out"
find . -name .git -prune -o -type f -print > "$list" 2>/dev/null || echo "COULD NOT CHECK  part of the folder would not open" >> "$out"

while IFS= read -r f; do
  if [ -s "$clean" ] && printf '%s\n' "$f" | grep -qiF -f "$clean"; then echo "FOUND  private-word  in a file name: $f" >> "$out"; fi
  case "$(basename "$f" | tr 'A-Z' 'a-z')" in
    .ds_store) echo "FOUND  mac-junk  $f" >> "$out"; continue ;;
    .env|.env.*|*.pem|*.key|*.p12|id_rsa*|id_ed25519*) echo "FOUND  key-file  $f (not opened)" >> "$out"; continue ;;
  esac
  [ -r "$f" ] || { echo "COULD NOT CHECK  $f (no permission to read it)" >> "$out"; continue; }
  [ -s "$f" ] || continue
  if ! grep -qI '' "$f"; then echo "COULD NOT CHECK  $f (not plain text: photo, PDF, zip or similar)" >> "$out"; continue; fi
  look email     '[a-z0-9._%+-]+@[a-z0-9-]+(\.[a-z0-9-]+)*\.[a-z]{2,}' "$f"
  look phone     '(^|[^0-9a-z.])(\+?[0-9]{1,3}[ .-]?)?\(?[2-9][0-9]{2}\)?[ .-]{0,2}[0-9]{3}[ .-]?[0-9]{4}([^0-9a-z]|$)|\+[0-9][0-9 ().-]{7,}[0-9]' "$f"
  look id-number '(^|[^0-9])([0-9]{3}-[0-9]{2}-[0-9]{4}|[0-9]{4}[ -][0-9]{4}[ -][0-9]{4}[ -][0-9]{4})([^0-9]|$)' "$f"
  look home-path '/(Users|home)/[^/ ]+|[A-Z]:\\Users\\' "$f"
  look key       '(sk|pk|rk)[-_][a-z0-9_-]{16,}|gh[a-z]_[a-z0-9]{20,}|github_pat_|AKIA[0-9A-Z]{16}|xox[a-z]-|AIza[a-z0-9_-]{30,}|-----BEGIN [A-Z ]*PRIVATE KEY' "$f"
  look password  '(password|passwd|secret|token|api[_-]?key)["'"'"']?[[:space:]]*[:=][[:space:]]*["'"'"']?[^[:space:]"'"'"']{6,}' "$f"
  if [ -s "$clean" ]; then grep -niF -f "$clean" "$f" | cut -d: -f1 | while read -r n; do echo "FOUND  private-word  $f:$n"; done >> "$out"; fi
done < "$list"

files=$(grep -c . "$list"); found=$(grep -c '^FOUND' "$out"); unsure=$(grep -c '^COULD' "$out")
[ "$files" -gt 0 ] || [ "$found" -gt 0 ] || not_run "the folder has no files"
sort -u "$out"
echo "Looked at $files files: $found found, $unsure could not check."
[ -s "$clean" ] || echo "No private words were given, so names were NOT checked."
echo "This finds patterns, not meaning. A person still has to read the copy."
[ "$found" -eq 0 ] && [ "$unsure" -eq 0 ]
