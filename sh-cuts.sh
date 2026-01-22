#!/bin/bash

# --- SH-CUTS LOADER ---
# Descobre o diretório real onde este script está, mesmo se for um link simbólico
export SH_CUTS_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# Carrega todos os módulos de aliases (.sh)
if [ -d "$SH_CUTS_DIR/aliases" ]; then
    for alias_file in "$SH_CUTS_DIR/aliases/"*.sh; do
        if [ -r "$alias_file" ]; then
            source "$alias_file"
        fi
    done
fi

# Adiciona scripts personalizados ao PATH do sistema
if [ -d "$SH_CUTS_DIR/scripts" ]; then
    # Evita duplicar no PATH se o script for rodado múltiplas vezes
    case ":$PATH:" in
        *":$SH_CUTS_DIR/scripts:"*) ;;
        *) export PATH="$SH_CUTS_DIR/scripts:$PATH" ;;
    esac
fi