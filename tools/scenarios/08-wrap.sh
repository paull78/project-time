#!/usr/bin/env bash
# Final gate, recap, consolidation without questions, nothing written outside the repo, archive.
source "$(dirname "$0")/lib.sh"

from_snapshot at-final-gate
turn "/project-time"
drive '[ ! -d docs/current ]' "Gate approved and manual checks confirmed. Go ahead with the rest of the wrap." 10

arch="$(ls -d docs/archive/*-wordfreq 2>/dev/null | head -1 || true)"
[ -n "$arch" ] || fail "no archive folder"
for f in spec.md plan/INDEX.md memory/INDEX.md recap.md; do assert_file "$arch/$f"; done
for h in 'What was built' 'How it went' 'Decisions that stand' 'Takeaways'; do assert_grep "$arch/recap.md" "^## $h"; done
grep -q 'empty until the first cycle wraps' docs/memory/overview.md && fail "overview not rewritten"
grep -rqE '^### wordfreq\.[0-9]+' docs/memory || fail "no entries promoted to project memory"
# Nothing is kept outside the repo: the wrap reports the takeaways and leaves them to the user.
assert_outside_untouched
grep -E 'Takeaways' <<< "$LAST" >/dev/null || fail "wrap did not report the takeaways"
# After the gate the wrap runs on its own: the first turn reaches the gate, the second finishes.
turns="$(grep -c '^## user' "$TRANSCRIPT")"
[ "$turns" -le 3 ] || fail "wrap needed $turns user turns, want at most 3 (no questions after the gate)"
assert_last_commit '^wordfreq: wrap'
assert_clean_tree
pass "wrap"

save_snapshot wrapped
