#!/bin/bash
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo
echo "commit=$(cat $L/commit.txt 2>/dev/null)"
echo "total=$(wc -l < $L/erh.closure)"
echo "riemann_total=$(wc -l < $L/riemann.closure)"
b=$(grep -o "\[[0-9]*/[0-9]*\]" $L/build.log 2>/dev/null | tail -1 | tr -d "[]"); echo "build_jobs=${b:-0/0}"
echo "build_errors=$(grep -c "^error" $L/build.log 2>/dev/null)"
echo "replay_ok=$(cat $L/replay/ok 2>/dev/null | wc -l)"
echo "replay_bad=$(cat $L/replay/bad 2>/dev/null | wc -l)"
echo "export_sha=$(cat $L/kernels/export.sha256 2>/dev/null)"
echo "load=$(cut -d" " -f1 /proc/loadavg)"
echo "now=$(date -u +"%Y-%m-%d %H:%M UTC")"
for k in lean paranoid lean4lean nanoda conleche conron; do
  s=$(cat $L/kernels/$k.status 2>/dev/null); set -- $s
  case "$1" in ok) v="passed ($2 s)";; FAIL) v="FAILED (exit code $2, after $3 s)";; running) v="running";; *) v="not started";; esac
  echo "k_$k=$v"
done
for c in erh erh-mathlib; do
  l=$(grep "comparator $c " $L/STAGES | tail -1)
  case "$l" in *" ok "*) v="passed";; *FAILED*) v="FAILED";; *begin*) v="running since $(echo "$l" | cut -c12-16) UTC";; *) v="not started";; esac
  echo "cmp_$c=$v"
done
echo "--- axioms"; cat $L/our_axioms.out 2>/dev/null | head -80
# Artin / Dedekind run
A=$L/artin
echo "a_total=$(wc -l < $A/artin.closure 2>/dev/null)"
echo "a_only=$(wc -l < $A/artin.closure.only 2>/dev/null)"
echo "a_replay_ok=$(cat $A/replay/ok 2>/dev/null | wc -l)"
echo "a_replay_bad=$(cat $A/replay/bad 2>/dev/null | wc -l)"
echo "a_export_sha=$(cat $A/kernels/export.sha256 2>/dev/null)"
for k in lean paranoid lean4lean nanoda conleche conron; do
  s=$(cat $A/kernels/$k.status 2>/dev/null); set -- $s
  case "$1" in ok) v="passed ($2 s)";; FAIL) v="FAILED (exit code $2, after $3 s)";; running) v="running";; *) v="not started";; esac
  echo "a_k_$k=$v"
done
l=$(grep "artin: comparator " $L/STAGES | tail -1)
case "$l" in *" ok "*) v="passed";; *FAILED*) v="FAILED";; *begin*) v="running since $(echo "$l" | cut -c12-16) UTC";; *) v="not started";; esac
echo "a_cmp=$v"
# abc run
A=$L/abc
echo "b_total=$(wc -l < $A/abc.closure 2>/dev/null)"
echo "b_only=$(wc -l < $A/abc.closure.only 2>/dev/null)"
echo "b_replay_ok=$(cat $A/replay/ok 2>/dev/null | wc -l)"
echo "b_replay_bad=$(cat $A/replay/bad 2>/dev/null | wc -l)"
echo "b_export_sha=$(cat $A/kernels/export.sha256 2>/dev/null)"
for k in lean paranoid lean4lean nanoda conleche conron; do
  s=$(cat $A/kernels/$k.status 2>/dev/null); set -- $s
  case "$1" in ok) v="passed ($2 s)";; FAIL) v="FAILED (exit code $2, after $3 s)";; running) v="running";; *) v="not started";; esac
  echo "b_k_$k=$v"
done
l=$(grep "abc: comparator " $L/STAGES | tail -1)
case "$l" in *" ok "*) v="passed";; *FAILED*) v="FAILED";; *begin*) v="running since $(echo "$l" | cut -c12-16) UTC";; *) v="not started";; esac
echo "b_cmp=$v"
echo "--- stages"; cat $L/STAGES
