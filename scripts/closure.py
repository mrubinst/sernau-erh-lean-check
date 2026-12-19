#!/usr/bin/env python3
"""Import closure, inside the repository, of the given root modules (follows `import` lines)."""
import os, re, sys
root = sys.argv[1]; mods = sys.argv[2:]
def path(m):
    for base in (os.path.join(root, 'src'), root):
        p = os.path.join(base, *m.split('.')) + '.lean'
        if os.path.exists(p): return p
    return None
seen, stack, ext = {}, list(mods), set()
while stack:
    m = stack.pop()
    if m in seen: continue
    p = path(m)
    if p is None: ext.add(m.split('.')[0]); continue
    seen[m] = p
    for line in open(p, encoding='utf-8'):
        mm = re.match(r'\s*import\s+(.*)', line)
        if mm:
            for x in mm.group(1).split():
                if x.startswith('--'): break
                stack.append(x)
for m in sorted(seen): print(m, os.path.relpath(seen[m], root))
print('# external roots:', ' '.join(sorted(ext)), file=sys.stderr)
