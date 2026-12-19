#!/bin/bash
# Stage 3 (after the build): axioms; then in parallel: kernel replay of every module, export + six
# checkers, lake comparator --paranoid (two challenge files).
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo; cd $W
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
until grep -q "build ok\|build FAILED" $L/STAGES; do sleep 30; done
grep -q "build ok" $L/STAGES || { st "post: build failed, stopping"; exit 1; }
st "axioms begin (OurAxioms.lean)"
cp -f $L/addons/OurAxioms.lean . && lake env lean OurAxioms.lean > $L/our_axioms.out 2>&1; rc=$?
n=$(grep -c "depends on axioms: \[propext, Classical.choice, Quot.sound\]" $L/our_axioms.out)
st "axioms rc=$rc: $n of 5 theorems depend exactly on [propext, Classical.choice, Quot.sound]; sorryAx: $(grep -c sorryAx $L/our_axioms.out)"
$L/replay.sh &
$L/kernels.sh &
$L/compare.sh &
wait
st "post finished"
