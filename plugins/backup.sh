#!/usr/bin/env bash

source "$PROD_HOME/core/logger.sh"

# Garante que a pasta de backup exista
mkdir -p "$PROD_BACKUP_DIR"

DATA=$(date +%Y%m%d_%H%M%S)
ARQUIVO_DESTINO="$PROD_BACKUP_DIR/docs_$DATA.tar.gz"

log_info "Iniciando compressão dos arquivos de $PROD_DOCS_DIR..."

# O parâmetro -C muda o diretório antes de comprimir, evitando pastas aninhadas no tar
if tar -czf "$ARQUIVO_DESTINO" -C "$PROD_DOCS_DIR" . 2>/dev/null; then
    log_info "Backup criado com sucesso: $ARQUIVO_DESTINO"
else
    log_error "Falha ao criar o backup."
    exit 1
fi
