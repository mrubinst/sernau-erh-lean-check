#!/bin/bash
# Stage 2: add our three files, compute the import closure, scan it, build.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo; cd $W
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
cp -f $L/addons/CheckERH.lean $L/addons/ChallengeERHMathlib.lean $L/addons/comparator-erh.json .
grep -q 'name = "CheckERH"' lakefile.toml || printf '\n# Added by the checker.\n[[lean_lib]]\nname = "CheckERH"\n\n[[lean_lib]]\nname = "ChallengeERHMathlib"\n' >> lakefile.toml
sed 's/"Challenge"/"ChallengeERHMathlib"/' comparator-erh.json > comparator-erh-mathlib.json
st "added (not in the repository): CheckERH.lean, ChallengeERHMathlib.lean, comparator-erh.json, comparator-erh-mathlib.json, two lean_lib entries in lakefile.toml"
python3 -I $L/closure.py $W Theorems.Riemann Statements CheckERH Challenge > $L/erh.closure 2> $L/closure.err
python3 -I $L/closure.py $W Theorems.Riemann > $L/riemann.closure 2>/dev/null
st "closure: $(wc -l < $L/riemann.closure) repository modules under Theorems.Riemann; $(wc -l < $L/erh.closure) with Statements, Challenge and CheckERH; $(cat $L/closure.err)"
# static scan of the closure
cut -d" " -f2 $L/erh.closure > $L/erh.files
: > $L/scan.txt
for k in "axiom" "sorry" "admit" "native_decide" "implemented_by" "extern" "unsafe" "ofReduceBool" "run_cmd" "initialize" "addDecl" "csimp" "#eval" "debug.skipKernelTC" "opaque" "macro" "elab" "syntax"; do
  n=$(cat $L/erh.files | xargs grep -n -w -- "$k" 2>/dev/null | grep -v -E "^\S+:[0-9]+:\s*(--|/-|\*)" | wc -l)
  echo "$k $n" >> $L/scan.txt
  [ "$n" -gt 0 ] && cat $L/erh.files | xargs grep -n -w -- "$k" 2>/dev/null | grep -v -E "^\S+:[0-9]+:\s*(--|/-|\*)" | head -40 > $L/scan.$k.txt
done
st "scan: $(tr "\n" " " < $L/scan.txt)"
st "build begin (lake build Statements Challenge ChallengeERHMathlib Theorems.Riemann CheckERH) lean=$(lean --version | head -1)"
t0=$(date +%s)
/usr/bin/time -v lake build Statements Challenge ChallengeERHMathlib Theorems.Riemann CheckERH > $L/build.log 2> $L/build.time; rc=$?
dt=$(( $(date +%s) - t0 )); echo $dt > $L/build.secs
if [ $rc -eq 0 ]; then st "build ok ${dt}s ($(grep -c "Built\|Replayed\|Compiled\|✔" $L/build.log) lines of progress; errors: $(grep -c "^error" $L/build.log))"
else st "build FAILED rc=$rc ${dt}s: $(grep -m1 "^error" $L/build.log | cut -c1-200)"; fi
