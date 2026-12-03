#!/usr/bin/env bash
# Pasa lo que está en beta a la versión principal.
# Uso: ./publicar.sh 1.5.4 ["resumen corto para el commit"]
#   --prueba   solo revisa que la versión principal quedaría igual a beta, sin cambiar nada.
set -euo pipefail
cd "$(dirname "$0")"

if [[ "${1:-}" == "--prueba" ]]; then MODO=prueba; else MODO=publicar; fi
V="${1:-}"; RESUMEN="${2:-}"
if [[ $MODO == publicar && ! "$V" =~ ^[0-9]+\.[0-9]+\.[0-9]+$ ]]; then
  echo "Uso: ./publicar.sh 1.5.4 [\"resumen\"]   o   ./publicar.sh --prueba"; exit 1
fi

# Antes de cambiar nada: todo en orden.
if [[ $MODO == publicar ]]; then
  [[ "$(git branch --show-current)" == main ]] || { echo "Tienes que estar en main."; exit 1; }
  if git rev-parse -q --verify "release/v$V" >/dev/null; then echo "Ya existe release/v$V."; exit 1; fi
  [[ -z "$(git status --porcelain)" ]] || { echo "Hay cambios sin commit. Haz commit de beta primero."; exit 1; }
  # Si algo falla a medias, deja los archivos como estaban.
  trap 'echo "No se publicó nada."; git checkout -q -- index.html sw.js CHANGELOG.md' ERR
fi

# Beta -> principal: solo cambian las rutas, la etiqueta BETA y el título.
python3 - "$MODO" <<'EOF'
import sys
s = open('beta/index.html', encoding='utf-8').read()
R = [
  ('href="../icons/', 'href="icons/', 2),
  ('href="../privacidad.html"', 'href="privacidad.html"', 1),
  ('<title>Eventos BETA</title>', '<title>Planificador de eventos</title>', 1),
  ('<span style="background:#7c4dff;color:#fff;border-radius:6px;padding:0 6px;font-size:12px;vertical-align:3px;margin-right:6px">BETA</span>', '', 1),
]
for a, b, n in R:
    if s.count(a) != n:
        sys.exit(f'beta/index.html cambió y el script no sabe convertirlo: se esperaba {n} vez "{a[:60]}" y aparece {s.count(a)}.')
    s = s.replace(a, b)
if '../' in s:
    sys.exit('Quedó una ruta "../" en la versión principal. Revisa beta/index.html.')
if sys.argv[1] == 'prueba':
    cur = open('index.html', encoding='utf-8').read()
    print('La versión principal ya es igual a beta.' if cur == s else 'Hay cambios en beta que aún no están en la versión principal.')
else:
    open('index.html', 'w', encoding='utf-8').write(s)
EOF
[[ $MODO == prueba ]] && exit 0

# Caché de la app y changelog.
sed -i -E "s/^const CACHE = 'eventos-v[0-9.]+';/const CACHE = 'eventos-v$V';/" sw.js
grep -q "eventos-v$V'" sw.js || { echo "No pude cambiar la caché en sw.js."; false; }
python3 - "$V" <<'EOF'
import sys, datetime
v = sys.argv[1]
p = 'CHANGELOG.md'; s = open(p, encoding='utf-8').read()
h = '## Beta (sin publicar)\n'
i = s.index(h) + len(h)
j = s.index('\n## v', i) + 1
body = s[i:j].strip()
if not body or body == '_Nada por ahora._':
    sys.exit('La sección Beta del changelog está vacía: anota los cambios antes de publicar.')
m = ['ene','feb','mar','abr','may','jun','jul','ago','sep','oct','nov','dic']
d = datetime.date.today()
s = s[:i] + f'_Nada por ahora._\n\n## v{v} ({d.day} {m[d.month-1]} {d.year})\n{body}\n\n' + s[j:]
open(p, 'w', encoding='utf-8').write(s)
EOF

git add index.html sw.js CHANGELOG.md
git commit -q -m "v$V${RESUMEN:+: $RESUMEN}"
git branch "release/v$V"
trap - ERR
git push -q origin main "release/v$V"
echo "Publicada v$V ($(git rev-parse --short HEAD)). Rama de respaldo: release/v$V."
