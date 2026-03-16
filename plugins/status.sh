#!/usr/bin/env bash

# Carrega o logger para uso interno do plugin
source "$PROD_HOME/core/logger.sh"

echo "==========================="
echo "    STATUS DO SISTEMA      "
echo "==========================="

echo -e "\n[CPU]"
top -bn1 | head -5

echo -e "\n[MEMÓRIA]"
free -h

echo -e "\n[DISCO]"
df -h

log_info "Verificação de status concluída pelo usuário $USER."
