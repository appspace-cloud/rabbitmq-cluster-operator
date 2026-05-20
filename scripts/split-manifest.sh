#!/usr/bin/env bash
# Usage: ./scripts/split-manifest.sh <cluster-operator.yml>
set -euo pipefail
MANIFEST="${1:-cluster-operator.yml}"
[ -f "$MANIFEST" ] || { echo "File not found: $MANIFEST"; exit 1; }
python3 -c "
import sys
with open('$MANIFEST') as f:
    content = f.read()
docs = [d.strip() for d in content.split('---') if d.strip()]
for doc in docs:
    kind = next((l.split(':',1)[1].strip() for l in doc.splitlines() if l.startswith('kind:')), '')
    name = next((l.split(':',1)[1].strip() for l in doc.splitlines() if l.strip().startswith('name:')), '')
    fname = f\"{kind.lower()}-{name.lower().replace('.', '-')}.yaml\"
    out = ('crds/' if kind == 'CustomResourceDefinition' else 'templates/') + fname
    open(out, 'w').write(doc + '\n')
    print(f'  {kind:35} -> {out}')
"
