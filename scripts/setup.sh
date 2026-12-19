#!/bin/bash
# Stage 1: toolchain, clone at the pinned commit, Mathlib cache.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn)
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh; mkdir -p $L $W
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
C=6b1a33c1a32933e35fb9584b09ac00f74f4eea16
st "toolchain leanprover/lean4:v4.36.0 install begin"
elan toolchain install leanprover/lean4:v4.36.0 > $L/elan.log 2>&1; rc=$?
st "toolchain rc=$rc bin: $(ls $HOME/.elan/toolchains/leanprover--lean4---v4.36.0/bin | tr "\n" " ")"
st "fetch begin (git clone https://github.com/lsernau/abc-lean, commit $C)"
cd $W && git clone -q https://github.com/lsernau/abc-lean repo > $L/clone.log 2>&1 && cd repo && git checkout -q $C; rc=$?
git rev-parse HEAD > $L/commit.txt
st "fetch rc=$rc commit=$(cat $L/commit.txt) date=$(git log -1 --format=%cI) lean_files=$(git ls-files "*.lean" | wc -l) toolchain=$(cat lean-toolchain)"
git ls-files -z | xargs -0 sha256sum > $L/SHA256SUMS.sources
st "cache_get begin"
lake exe cache get > $L/cache.log 2>&1; rc=$?
if [ $rc -ne 0 ]; then st "cache_get retry rc=$rc"; lake exe cache get > $L/cache.log2 2>&1; rc=$?; fi
st "cache_get rc=$rc"
st "setup finished"
