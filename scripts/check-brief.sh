#!/usr/bin/env bash
# Deterministic checks for a dowse BRIEF.md. No LLM, no network.
# Usage: check-brief.sh <brief.md>
# Exit 0: no failures (warnings may print). Exit 1: failures. Exit 2: usage error.
set -u

f="${1:-}"
if [ -z "$f" ] || [ ! -f "$f" ]; then
  echo "usage: check-brief.sh <brief.md>" >&2
  exit 2
fi

fail=0
warn=0
fail() { echo "FAIL: $*"; fail=$((fail + 1)); }
warn() { echo "WARN: $*"; warn=$((warn + 1)); }
# report "<lines>" fail|warn : print each non-empty line and count it.
report() {
  [ -n "$1" ] || return 0
  printf '%s\n' "$1"
  c=$(printf '%s\n' "$1" | grep -c .)
  if [ "$2" = fail ]; then fail=$((fail + c)); else warn=$((warn + c)); fi
}

# Strip fenced code blocks and HTML comments so templates and markers never trip checks.
body=$(awk '/^```/{c=!c; next} !c' "$f" | sed -e 's/<!--.*-->//' -e 's/`[^`]*`//g')  # drop fences, comments, inline code

has_heading() { printf '%s\n' "$body" | grep -qiE "^##[[:space:]]+$1([[:space:]]|$)"; }
section() {
  # Print the content of section "## <name>" up to the next "## ".
  printf '%s\n' "$body" | awk -v n="$1" '
    BEGIN { IGNORECASE = 1 }
    /^##[ \t]+/ { insec = (tolower($0) ~ "^##[ \t]+" tolower(n) "([ \t]|$)"); next }
    insec { print }'
}

# Scale (from the 'Scale:' line) loosens a few checks for throwaway briefs.
scale=$(grep -iE '^Scale:' "$f" | head -1 | sed -E 's/^[Ss]cale:[[:space:]]*//' | tr 'A-Z' 'a-z' | awk '{print $1}')
[ -n "$scale" ] || warn "no 'Scale:' line (throwaway | personal | shared)"
min_ac=3
[ "$scale" = throwaway ] && min_ac=2

# 1. Required sections.
for s in "One line" "Job and trigger" "Success and kill criteria" "Smallest slice" \
         "Acceptance criteria" "Open decisions"; do
  has_heading "$s" || fail "missing section: $s"
done
has_heading "Non-goals" || { [ "$scale" = throwaway ] || fail "missing section: Non-goals"; }

# 2. Placeholders left over from the template.
out=$(printf '%s\n' "$body" | grep -nE '<[A-Za-z][^>]*>|\b(TBD|TODO|FIXME|XXX)\b|\?\?\?' | sed 's/^/FAIL: placeholder left in text: /')
report "$out" fail

# 3. Empty sections (heading with no content).
out=$(printf '%s\n' "$body" | awk '
  /^##[ \t]+/ { if (name != "" && !seen) print "FAIL: empty section: " name; name=$0; seen=0; next }
  NF { seen=1 }
  END { if (name != "" && !seen) print "FAIL: empty section: " name }')
report "$out" fail

# 4. Acceptance criteria: at least 3 checkboxes.
n=$(section "Acceptance criteria" | grep -cE '^[[:space:]]*-[[:space:]]\[[ xX]\]')
[ "$n" -ge "$min_ac" ] || fail "acceptance criteria: need at least $min_ac checkbox items, found $n"

# 5. Non-goals: at least 1 bullet.
if has_heading "Non-goals"; then
  n=$(section "Non-goals" | grep -cE '^[[:space:]]*[-*][[:space:]]+[^[:space:]]')
  [ "$n" -ge 1 ] || fail "non-goals: need at least 1 bullet, found $n"
fi

# 6. Kill criterion present.
section "Success and kill criteria" | grep -qiE 'drop if' || fail "success section has no 'Drop if:' line"
section "Success and kill criteria" | grep -qiE 'keep if' || warn "success section has no 'Keep if:' line"

# 7. Every open decision has a default and a way to resolve it.
out=$(section "Open decisions" | grep -E '^[[:space:]]*[-*][[:space:]]' | while IFS= read -r l; do
  echo "$l" | grep -qi 'default:'     || echo "FAIL: open decision without 'Default:': $l"
  echo "$l" | grep -qiE 'resolve by:' || echo "FAIL: open decision without 'Resolve by:': $l"
done)
report "$out" fail

# 7b. Conflicts and raised risks should land in the brief (not for throwaway).
has_heading "Decisions and conflicts" || [ "$scale" = throwaway ] || warn "no 'Decisions and conflicts' section: every risk or conflict raised in the interview needs a home"

# 8. Riskiest assumption has a test.
if has_heading "Riskiest assumption"; then
  section "Riskiest assumption" | grep -qiE 'cheapest test' || fail "riskiest assumption has no 'Cheapest test:'"
else
  [ "$scale" = throwaway ] || warn "no 'Riskiest assumption' section (fine for throwaway only)"
fi

# 9. Unmeasurable adjectives (warn only; rewrite with a number or a scene).
vague='user[- ]friendly|intuitive|seamless|robust|scalable|modern|sleek|easy[- ]to[- ]use|fast|performant|lightweight|powerful|flexible'
out=$(printf '%s\n' "$body" | grep -niE "\b($vague)\b" | sed 's/^/WARN: vague wording: /')
report "$out" warn

# 10. Unverifiable acceptance wording.
out=$(section "Acceptance criteria" | grep -niE 'works (well|correctly|properly)|feels|looks good|as needed|etc\.?' | sed 's/^/WARN: acceptance criterion may not be verifiable: /')
report "$out" warn

# 11. Provenance: report counts so the user sees how much was not stated.
inf=$(grep -ciE '\(inferred[:)]' "$f"); ass=$(grep -ciE '\(assumed[:)]' "$f")
echo "INFO: provenance tags: $inf inferred, $ass assumed"

echo "RESULT: $fail failure(s), $warn warning(s)"
[ "$fail" -eq 0 ]
