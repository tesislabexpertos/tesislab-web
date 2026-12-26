#!/usr/bin/env bash
# Arma el sitio completo para Cloudflare Pages conservando las direcciones actuales:
#   /              -> repositorio tesislabexpertos.github.io
#   /tesislab-web/ -> este repositorio
# Comando de compilación: bash .cloudflare/build.sh   Carpeta de salida: dist
set -euo pipefail
rm -rf dist raiz_tmp
git clone --depth 1 https://github.com/tesislabexpertos/tesislabexpertos.github.io.git raiz_tmp
mkdir -p dist/tesislab-web
tar -C raiz_tmp --exclude=./.git --exclude=./CNAME -cf - . | tar -C dist -xf -
tar --exclude=./.git --exclude=./.github --exclude=./.cloudflare --exclude=./dist --exclude=./raiz_tmp -cf - . | tar -C dist/tesislab-web -xf -
rm -rf raiz_tmp
echo "Sitio listo: $(find dist -type f | wc -l) archivos"
