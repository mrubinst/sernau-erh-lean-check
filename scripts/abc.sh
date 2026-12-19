#!/bin/bash
# abc: the fourteen theorems of src/Theorems/Abc*.lean, same tree and toolchain as the ERH run.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; A=$L/abc; W=/tmp/mrubinst_claude_serh/repo; mkdir -p $A/kernels $A/replay/logs; cd $W
B=$HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) abc: $*" >> $L/STAGES; }
cp -f $L/addons/CheckAbc.lean $L/addons/OurAxiomsAbc.lean $L/addons/comparator-abc.json .
grep -q 'name = "CheckAbc"' lakefile.toml || printf '\n[[lean_lib]]\nname = "CheckAbc"\n' >> lakefile.toml
st "added (not in the repository): CheckAbc.lean, comparator-abc.json, one lean_lib entry in lakefile.toml"
python3 -I $L/closure.py $W Theorems.Abc Theorems.AbcNumberField Theorems.AbcManyTerms > $A/abc.closure.only 2>/dev/null
python3 -I $L/closure.py $W Theorems.Abc Theorems.AbcNumberField Theorems.AbcManyTerms Statements CheckAbc Challenge > $A/abc.closure 2> $A/closure.err
cut -d" " -f2 $A/abc.closure > $A/abc.files
: > $A/scan.txt
for k in "axiom" "sorry" "admit" "native_decide" "implemented_by" "extern" "unsafe" "ofReduceBool" "run_cmd" "initialize" "addDecl" "csimp" "#eval" "debug.skipKernelTC" "opaque" "macro" "elab" "syntax"; do
  n=$(cat $A/abc.files | xargs grep -n -w -- "$k" 2>/dev/null | grep -v -E "^\S+:[0-9]+:\s*(--|/-|\*)" | wc -l); echo "$k $n" >> $A/scan.txt
  [ "$n" -gt 0 ] && cat $A/abc.files | xargs grep -n -w -- "$k" 2>/dev/null | grep -v -E "^\S+:[0-9]+:\s*(--|/-|\*)" | head -40 > $A/scan.$k.txt
done
echo "axiom_decls $(cat $A/abc.files | xargs grep -n -E "^\s*(private |protected )?axiom\s" | wc -l)" >> $A/scan.txt
echo "sorry_outside_challenge $(cat $A/abc.files | xargs grep -n -w sorry | grep -v "^Challenge.lean" | wc -l)" >> $A/scan.txt
st "closure: $(wc -l < $A/abc.closure.only) repository modules under the three abc files; $(wc -l < $A/abc.closure) with Statements, Challenge and CheckAbc ($(comm -13 <(cut -d" " -f1 $L/erh.closure | sort) <(cut -d" " -f1 $A/abc.closure | sort) | wc -l) not in the ERH closure); scan: $(tr "\n" " " < $A/scan.txt)"
st "build begin (lake build Theorems.Abc Theorems.AbcNumberField Theorems.AbcManyTerms CheckAbc)"; t0=$(date +%s)
/usr/bin/time -v lake build Theorems.Abc Theorems.AbcNumberField Theorems.AbcManyTerms CheckAbc > $A/build.log 2> $A/build.time; rc=$?; dt=$(( $(date +%s) - t0 ))
if [ $rc -ne 0 ]; then st "build FAILED rc=$rc ${dt}s: $(grep -m1 "^error" $A/build.log | cut -c1-200)"; exit 1; fi
st "build ok ${dt}s (errors: $(grep -c "^error" $A/build.log))"
lake env lean OurAxiomsAbc.lean > $A/our_axioms.out 2>&1; rc=$?
st "axioms rc=$rc: $(grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]" $A/our_axioms.out) of 14 theorems depend exactly on [propext, Classical.choice, Quot.sound]; sorryAx: $(grep -c sorryAx $A/our_axioms.out)"
# replay
( : > $A/replay/ok; : > $A/replay/bad; st "replay begin ($(wc -l < $A/abc.closure) modules, 64 at a time)"
  cut -d" " -f1 $A/abc.closure | xargs -P 64 -I{} bash -c 'lake env leanchecker {} > '$A'/replay/logs/{}.log 2>&1 && echo {} >> '$A'/replay/ok || echo {} >> '$A'/replay/bad'
  st "replay done ok=$(wc -l < $A/replay/ok) bad=$(wc -l < $A/replay/bad)" ) &
# export + six checkers
( EXP=/tmp/mrubinst_claude_serh/export/abc.ndjson; K=$A/kernels; THREADS=32
  AX="propext Quot.sound Classical.choice"
  PRIM="Quot Quot.mk Quot.lift Quot.ind Nat.add Nat.sub Nat.mul Nat.pow Nat.gcd Nat.div Nat.mod Nat.beq Nat.ble Nat.land Nat.lor Nat.xor Nat.shiftLeft Nat.shiftRight String.ofList Char.ofNat List eagerReduce Nat String String.mk Char optParam autoParam semiOutParam outParam"
  DECLS="Statements.abc.proof Statements.abc_explicit.proof Statements.abc_finite.proof Statements.abc_int.proof Statements.abc_numberField.proof Statements.abc_numberField_of_finrank_le.proof Statements.abc_numberField_explicit.proof Statements.abc_numberField_relative.proof Statements.abc_numberField_all_degrees.proof Statements.abc_numberField_all_degrees_two.proof Statements.unit_equation_finite.proof Statements.abc_many_terms.proof Statements.abc_many_terms_numberField.proof Statements.abc_many_terms_explicit.proof "
  st "export begin (leanexport CheckAbc, fourteen theorems)"; t0=$(date +%s)
  lake env leanexport CheckAbc -- $PRIM $DECLS $AX > $EXP.tmp 2> $K/export.err; rc=$?
  if [ $rc -eq 0 ] && [ -s $EXP.tmp ]; then mv -f $EXP.tmp $EXP; sha256sum $EXP | cut -c1-64 > $K/export.sha256
    st "export ok $(( $(date +%s) - t0 ))s $(du -h $EXP | cut -f1) $(wc -l < $EXP) lines sha256=$(cut -c1-16 $K/export.sha256)"
  else st "export FAILED rc=$rc: $(tail -1 $K/export.err | cut -c1-160)"; exit 1; fi
  printf "{\"use_stdin\":false,\"export_file_path\":\"%s\",\"permitted_axioms\":[\"propext\",\"Quot.sound\",\"Classical.choice\"],\"unpermitted_axiom_hard_error\":true,\"num_threads\":%d,\"nat_extension\":true,\"string_extension\":true}" "$EXP" "$THREADS" > "$K/nanoda.json"
  kcmd(){ case $1 in
    lean) echo "$B/leanchecker --silent --from-export $EXP";; paranoid) echo "$B/leanchecker-paranoid --silent --from-export $EXP";;
    lean4lean) echo "$B/lean4lean --import $EXP";; nanoda) echo "$B/nanoda_bin $K/nanoda.json";;
    conleche) echo "$B/con-leche --jobs=$THREADS $EXP";; conron) echo "$B/con-ron --jobs=$THREADS $EXP";; esac; }
  for k in nanoda lean conron conleche paranoid lean4lean; do
    ( c=$(kcmd $k); st "kernel $k begin"; echo running > $K/$k.status; t0=$(date +%s)
      ( cd /tmp && /usr/bin/time -v $c ) > $K/$k.log 2> $K/$k.time; rc=$?; dt=$(( $(date +%s) - t0 ))
      if [ $rc -eq 0 ]; then echo "ok $dt" > $K/$k.status; st "kernel $k ok ${dt}s"
      else echo "FAIL $rc $dt" > $K/$k.status; st "kernel $k FAILED rc=$rc ${dt}s: $(grep -v "^\s" $K/$k.time | tail -1 | cut -c1-140)"; fi ) &
  done; wait; st "kernels finished" ) &
# comparator --paranoid inside landrun
( mkdir -p /tmp/mrubinst_claude_serh/tmp
  LR="/u/mrubinst/oaierh/tools/landrun --best-effort --rox / --rwx /tmp/mrubinst_claude_serh --rw /dev/null --unrestricted-network --env PATH --env HOME --env LEAN_ABORT_ON_PANIC --env TMPDIR=/tmp/mrubinst_claude_serh/tmp"
  st "comparator begin (lake comparator --paranoid --config comparator-abc.json --inadvisably-no-sandbox, inside landrun)"; t0=$(date +%s)
  /usr/bin/time -v $LR -- $HOME/.elan/bin/lake comparator --paranoid --config comparator-abc.json --inadvisably-no-sandbox > $A/comparator.log 2> $A/comparator.err; rc=$?; dt=$(( $(date +%s) - t0 ))
  if [ $rc -eq 0 ]; then st "comparator ok ${dt}s: $(tail -1 $A/comparator.log | cut -c1-120)"; else st "comparator FAILED rc=$rc ${dt}s: $(grep -v "^\s" $A/comparator.err | grep -v "landrun:warn\|Sandbox disabled" | tail -1 | cut -c1-160)"; fi ) &
wait
st "finished"
