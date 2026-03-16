#!/usr/bin/env bash

echo "======================================"
echo " Instalador PROD (Framework de Automação)"
echo "======================================"

PROD_DIR="$HOME/prod"
BASHRC_FILE="$HOME/.bashrc"

# 1. Configuração do Ambiente (.env)
if [[ ! -f "$PROD_DIR/.env" ]]; then
    echo "[SETUP] Criando arquivo .env a partir do template..."
    # Se você ainda não tem o .env.example, crie um simples com as variáveis do Passo 1
    cp "$PROD_DIR/.env.example" "$PROD_DIR/.env" 2>/dev/null || touch "$PROD_DIR/.env"
else
    echo "[SETUP] Arquivo .env já existe. Ignorando."
fi

# 2. Permissões de Execução (Idempotente)
echo "[SETUP] Aplicando permissões de execução aos binários e plugins..."
chmod +x "$PROD_DIR/bin/prod"
chmod +x "$PROD_DIR"/plugins/*.sh

# 3. Injeção no PATH
if grep -q "$PROD_DIR/bin" "$BASHRC_FILE"; then
    echo "[SETUP] O diretório bin já está no seu PATH."
else
    echo "[SETUP] Adicionando $PROD_DIR/bin ao PATH no $BASHRC_FILE..."
    echo -e "\n# PROD CLI Automations\nexport PATH=\"$PROD_DIR/bin:\$PATH\"" >> "$BASHRC_FILE"
    echo "⚠️ Por favor, reinicie o terminal ou execute: source ~/.bashrc"
fi

echo "======================================"
echo " Instalação concluída com sucesso!    "
echo " Teste digitando: prod                "
echo "======================================"
