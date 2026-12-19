#!/bin/bash
# Export the five theorems with everything they depend on (leanexport of this toolchain, the targets
# lake comparator uses), then run the six checkers bundled with Lean v4.36.0 on it, in parallel.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo; K=$L/kernels; mkdir -p $K /tmp/mrubinst_claude_serh/export; cd $W
B=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin
EXP=/tmp/mrubinst_claude_serh/export/erh.ndjson
THREADS=${THREADS:-32}
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
AX="propext Quot.sound Classical.choice"
PRIM="Quot Quot.mk Quot.lift Quot.ind Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce Nat String String.mk Char optParam autoParam semiOutParam outParam"
DECLS="Statements.riemannHypothesis.proof Statements.generalizedRiemannHypothesis.proof Statements.extendedRiemannHypothesis.proof Statements.extendedRiemannHypothesis_entire.proof Statements.exists_continuation_dedekindZeta.proof"
if [ ! -s $EXP ]; then
  st "export begin (leanexport CheckERH, five theorems)"; t0=$(date +%s)
  lake env leanexport CheckERH -- $PRIM $DECLS $AX > $EXP.tmp 2> $K/export.err; rc=$?
  if [ $rc -eq 0 ] && [ -s $EXP.tmp ]; then mv -f $EXP.tmp $EXP; sha256sum $EXP | cut -c1-64 > $K/export.sha256
    st "export ok $(( $(date +%s) - t0 ))s $(du -h $EXP | cut -f1) $(wc -l < $EXP) lines sha256=$(cut -c1-16 $K/export.sha256)"
  else st "export FAILED rc=$rc: $(tail -1 $K/export.err | cut -c1-160)"; exit 1; fi
fi
kcmd(){ case $1 in
  lean)      echo "$B/leanchecker --silent --from-export $EXP";;
  paranoid)  echo "$B/leanchecker-paranoid --silent --from-export $EXP";;
  lean4lean) echo "$B/lean4lean --import $EXP";;
  nanoda)    printf "{\"use_stdin\":false,\"export_file_path\":\"%s\",\"permitted_axioms\":[\"propext\",\"Quot.sound\",\"Classical.choice\"],\"unpermitted_axiom_hard_error\":true,\"num_threads\":%d,\"nat_extension\":true,\"string_extension\":true}" "$EXP" "$THREADS" > "$K/nanoda.json"
             echo "$B/nanoda_bin $K/nanoda.json";;
  conleche)  echo "$B/con-leche --jobs=$THREADS $EXP";;
  conron)    echo "$B/con-ron --jobs=$THREADS $EXP";;
esac; }
run_kernel(){ local k=$1 c; c=$(kcmd $k); st "kernel $k begin"; echo running > $K/$k.status; local t0=$(date +%s)
  ( cd /tmp && /usr/bin/time -v $c ) > $K/$k.log 2> $K/$k.time; local rc=$?; local dt=$(( $(date +%s) - t0 ))
  if [ $rc -eq 0 ]; then echo "ok $dt" > $K/$k.status; st "kernel $k ok ${dt}s"
  else echo "FAIL $rc $dt" > $K/$k.status; st "kernel $k FAILED rc=$rc ${dt}s: $(grep -v "^\s" $K/$k.time | tail -1 | cut -c1-140)"; fi; }
for k in ${@:-nanoda lean conron conleche paranoid lean4lean}; do run_kernel $k & done; wait
st "kernels finished"
