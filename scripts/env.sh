#!/usr/bin/env bash
# Ativa a venv do curso. Uso obrigatório com source: source scripts/env.sh
_root="$(cd "$(dirname "${BASH_SOURCE[0]:-$0}")/.." && pwd)"
if [ ! -f "$_root/.venv/bin/activate" ]; then
    echo "venv não encontrada em $_root/.venv" >&2
    unset _root
    return 1 2>/dev/null || exit 1
fi
. "$_root/.venv/bin/activate"
echo "llm_engineering: $(python --version) ($(basename "$VIRTUAL_ENV"))"
unset _root
