#!/usr/bin/env bash

load_env() {
    local env_file="$1"
    
    if [[ ! -f "$env_file" ]]; then
        echo "ERRO CRÍTICO: Arquivo de configuração $env_file não encontrado."
        exit 1
    fi

    # Lê o arquivo ignorando linhas em branco e comentários (#)
    set -o allexport
    while IFS= read -r line || [[ -n "$line" ]]; do
        if [[ ! "$line" =~ ^[[:space:]]*# ]] && [[ -n "$line" ]]; then
            # Avalia a variável para expandir o $HOME corretamente
            eval "$line"
        fi
    done < "$env_file"
    set +o allexport
}
