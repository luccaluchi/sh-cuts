#!/bin/bash

# --- Configurações ---
# Detecta o diretório atual para garantir que o caminho esteja correto
# Se preferir fixo, mantenha: REPO_DIR="$HOME/repos/sh-cuts"
REPO_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
BASH_RC="$HOME/.bashrc"
ENTRYPOINT="$REPO_DIR/sh-cuts.sh"
MARKER="# --- sh-cuts loader ---"

echo "🚀 Iniciando instalação do sh-cuts..."
echo "📂 Diretório detectado: $REPO_DIR"

# 1. Validação de Integridade (Evita erro se o arquivo sumiu)
if [ ! -f "$ENTRYPOINT" ]; then
    echo "❌ Erro Crítico: O arquivo 'sh-cuts.sh' não foi encontrado em:"
    echo "   $ENTRYPOINT"
    echo "   Certifique-se de estar rodando este script dentro da pasta do repositório."
    exit 1
fi

# 2. Permissões de Execução
chmod +x "$ENTRYPOINT"
echo "✅ Permissões de execução aplicadas."

# 3. Idempotência Robusta (Busca pelo MARCADOR, não pelo comando)
# O flag -F garante que o grep busque a string exata, sem interpretar caracteres especiais.
if grep -qF "$MARKER" "$BASH_RC"; then
    echo "ℹ️  O loader já está configurado no .bashrc. Nenhuma alteração necessária."
else
    # 4. Backup de Segurança (Boa prática de Engenharia)
    cp "$BASH_RC" "${BASH_RC}.bak.$(date +%s)"
    echo "📦 Backup do .bashrc criado."

    # 5. Injeção Segura
    echo "" >> "$BASH_RC"
    echo "$MARKER" >> "$BASH_RC"
    echo "if [ -f \"$ENTRYPOINT\" ]; then" >> "$BASH_RC"
    echo "    source \"$ENTRYPOINT\"" >> "$BASH_RC"
    echo "fi" >> "$BASH_RC"
    
    echo "✅ Configuração injetada com sucesso no .bashrc."
fi

echo "🎉 Instalação concluída! Execute 'source ~/.bashrc' para carregar."