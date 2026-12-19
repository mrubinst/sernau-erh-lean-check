#!/bin/bash
# leanchecker on every repository module of the closure: re-add each declaration through the kernel.
export PATH=$HOME/.elan/bin:$PATH
ulimit -n $(ulimit -Hn); ulimit -s unlimited 2>/dev/null || true
L=/u/mrubinst/serh; W=/tmp/mrubinst_claude_serh/repo; cd $W; R=$L/replay; mkdir -p $R/logs; : > $R/ok; : > $R/bad
st(){ echo "$(date -u +%FT%TZ) $(hostname -s) $*" >> $L/STAGES; }
st "replay begin (leanchecker on each of $(wc -l < $L/erh.closure) modules, 64 at a time)"
cut -d" " -f1 $L/erh.closure | xargs -P 64 -I{} bash -c 'lake env leanchecker {} > '$R'/logs/{}.log 2>&1 && echo {} >> '$R'/ok || echo {} >> '$R'/bad'
st "replay done ok=$(wc -l < $R/ok) bad=$(wc -l < $R/bad)"
