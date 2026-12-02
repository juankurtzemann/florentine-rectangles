#!/bin/sh
# Usage: ./run_c.sh FILE  -> feeds a certificate to check_literal (build it first)
f="$1"
grep -v '^#' "$f" | awk 'NF' > /tmp/fr_rows.$$
r=$(wc -l < /tmp/fr_rows.$$ | tr -d ' ')
N=$(head -1 /tmp/fr_rows.$$ | wc -w | tr -d ' ')
{ echo "$N $r"; cat /tmp/fr_rows.$$; } | "$(dirname "$0")/check_literal"
rm -f /tmp/fr_rows.$$
