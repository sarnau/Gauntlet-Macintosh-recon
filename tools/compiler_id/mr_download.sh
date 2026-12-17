#!/bin/sh
# Download one file from Macintosh Repository: mr_download.sh <download id> <output file> <expected sha1>
# The site serves an interstitial page with a form token; this posts that form like the browser does.
set -e
id=$1; out=$2; sha=$3
ua="Mozilla/5.0"
page=$(mktemp)
curl -sSL -A "$ua" -o "$page" "https://www.macintoshrepository.org/download.php?id=$id"
d=$(grep -o 'name="d" value="[^"]*"' "$page" | sed 's/.*value="//;s/"$//')
if [ -z "$d" ]; then sed -e 's/<[^>]*>/ /g' "$page" | tr -s ' \r\n' ' ' | head -c 400; echo; rm -f "$page"; exit 2; fi
rm -f "$page"
curl -sSL -A "$ua" -e "https://www.macintoshrepository.org/download.php?id=$id" \
  --data-urlencode "d=$d" --data-urlencode "via_http=1" -o "$out" \
  "https://www.macintoshrepository.org/download.php?u=0&id=$id&go=1"
got=$(shasum "$out" | cut -d' ' -f1)
echo "$out $(wc -c < "$out") bytes sha1 $got"
[ "$got" = "$sha" ] && echo "checksum OK" || { echo "checksum MISMATCH (expected $sha)"; exit 3; }
