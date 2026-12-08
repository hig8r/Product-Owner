#!/usr/bin/env bash
# Instala os comandos do time de produto como comandos GLOBAIS do Claude Code.
# Depois disso, /po /story /techlead ... funcionam de qualquer pasta do seu Mac,
# inclusive de dentro do repositorio do backend.
#
# Uso:  bash instalar-local.sh
# Rodar de novo e seguro: sobrescreve a instalacao anterior.

set -euo pipefail

PO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="$HOME/.claude/commands"
ORIGEM="$PO_DIR/.claude/commands"

if [[ "$PO_DIR" == *" "* ]]; then
  echo "ERRO: o caminho tem espaco em branco:"
  echo "  $PO_DIR"
  echo "Renomeie a pasta (ex.: Product-Owner, sem espaco) e rode de novo."
  exit 1
fi

if [[ ! -d "$ORIGEM" ]]; then
  echo "ERRO: nao encontrei $ORIGEM"
  echo "Rode este script de dentro da pasta do repositorio Product-Owner."
  exit 1
fi

mkdir -p "$DEST"

n=0
for f in "$ORIGEM"/*.md; do
  nome="$(basename "$f")"
  awk -v po="$PO_DIR" '
    BEGIN { fm = 0; injetado = 0 }
    /^---$/ { fm++; print; next }
    fm == 2 && injetado == 0 {
      print ""
      print "> **Raiz do time de produto:** `" po "`"
      print "> Todos os caminhos citados neste comando sao relativos a essa raiz."
      print "> Leia E ESCREVA sempre a partir dela, inclusive os arquivos de `memoria/`."
      print "> Se voce estiver em outro repositorio, esse outro repositorio e o CODIGO em analise,"
      print "> nunca o destino das anotacoes do time de produto."
      injetado = 1
    }
    { print }
  ' "$f" | sed -E "s|^cat (.*)\$|cat $PO_DIR/\1|" > "$DEST/$nome"
  n=$((n + 1))
done

echo "OK: $n comandos instalados em $DEST"
echo "Raiz apontada: $PO_DIR"
echo
echo "Comandos disponiveis agora de qualquer pasta:"
for f in "$DEST"/*.md; do printf '  /%s\n' "$(basename "$f" .md)"; done
