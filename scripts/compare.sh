#!/bin/bash
# lake comparator --paranoid (Lean v4.36.0) on two challenge files:
#   comparator-erh.json          challenge = the repository's Challenge.lean (on Statements.lean)
#   comparator-erh-mathlib.json  challenge = ChallengeERHMathlib.lean (the same statements on Mathlib alone)
# bwrap cannot create user namespaces on this machine (uid map: permission denied), so the built-in
# sandbox is off; instead the whole run is confined by landrun (Landlock): read everywhere, write and
# execute only under /tmp/mrubinst_claude_serh (TMPDIR points there); logs are written by this script.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo; cd $W
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
mkdir -p /tmp/mrubinst_claude_serh/tmp
LR="/u/mrubinst/oaierh/tools/landrun --best-effort --rox / --rwx /tmp/mrubinst_claude_serh --rw /dev/null --unrestricted-network --env PATH --env HOME --env LEAN_ABORT_ON_PANIC --env TMPDIR=/tmp/mrubinst_claude_serh/tmp"
for c in ${@:-erh erh-mathlib}; do
  st "comparator $c begin (lake comparator --paranoid --config comparator-$c.json --inadvisably-no-sandbox, inside landrun)"
  t0=$(date +%s)
  /usr/bin/time -v $LR -- $HOME/.elan/bin/lake comparator --paranoid --config comparator-$c.json --inadvisably-no-sandbox > $L/comparator.$c.log 2> $L/comparator.$c.err; rc=$?
  dt=$(( $(date +%s) - t0 ))
  if [ $rc -eq 0 ]; then st "comparator $c ok ${dt}s: $(tail -1 $L/comparator.$c.log | cut -c1-120)"; else st "comparator $c FAILED rc=$rc ${dt}s: $(grep -v "^\s" $L/comparator.$c.err | tail -1 | cut -c1-160)"; fi
done
st "comparator finished"
