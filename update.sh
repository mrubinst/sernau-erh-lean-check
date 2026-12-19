#!/bin/bash
# Pull progress from the build machine, regenerate index.html, push on change.
cd "$(dirname "$0")"
UW="ssh -o BatchMode=yes -o ConnectTimeout=20 -J mrubinst@biglinux.math.uwaterloo.ca mrubinst@cpu162"
P=$($UW '/u/mrubinst/serh/progress.sh') || exit 0
[ -n "$P" ] || exit 0
printf "%s\n" "$P" > remote.txt
python3 -I gen.py > /dev/null || exit 1
$UW 'cd /u/mrubinst/serh && tar cf - erh.closure riemann.closure SHA256SUMS.sources STAGES scan.txt $(ls scan.*.txt our_axioms.out build.secs comparator.*.log comparator.*.err kernels/*.status kernels/*.log kernels/*.time kernels/*.err kernels/export.sha256 kernels/nanoda.json diag/* artin/artin.closure artin/scan.txt artin/our_axioms.out artin/comparator.log artin/comparator.err artin/kernels/*.status artin/kernels/*.log artin/kernels/*.time artin/kernels/export.sha256 artin/kernels/nanoda.json artin/replay/ok artin/replay/bad abc/abc.closure abc/scan.txt abc/our_axioms.out abc/comparator.log abc/comparator.err abc/kernels/*.status abc/kernels/*.log abc/kernels/*.time abc/kernels/export.sha256 abc/kernels/nanoda.json abc/replay/ok abc/replay/bad replay/ok replay/bad 2>/dev/null | xargs -r ls -l | awk "\$5<1000000{print \$NF}")' | tar xf - 2>/dev/null
mkdir -p scripts; $UW 'cd /u/mrubinst/serh && tar cf - *.sh *.py addons' | tar xf - -C scripts 2>/dev/null
git add -A; git diff --cached --quiet || { git commit -qm "status $(date -u +'%Y-%m-%d %H:%M UTC')"; git push -q origin HEAD:main 2>/dev/null; }
grep -E "^(build_jobs|total|replay_ok)=" remote.txt | tr '\n' ' '; tail -1 STAGES
