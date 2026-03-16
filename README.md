# PROD: Framework de Automação Pessoal em Bash

O **prod** é uma ferramenta CLI (Command Line Interface) modular e extensível, construída inteiramente em Bash, projetada para automatizar rotinas de ambiente de trabalho, monitoramento de recursos e rotinas de backup.

## 🏗️ Arquitetura

O projeto foi construído aplicando princípios de Engenharia de Software e práticas DevOps:

* **Front Controller / Plugin Architecture:** O núcleo (`bin/prod`) atua como um roteador dinâmico. Novos comandos podem ser adicionados simplesmente criando novos scripts na pasta `plugins/`, sem necessidade de alterar o código central (Aberto para extensão, Fechado para modificação).
* **12-Factor App (Configurações):** Nenhuma variável de ambiente (caminhos, limites de alerta) possui *hardcode*. Tudo é gerenciado através de um arquivo `.env` seguro.
* **Daemon & PID Management:** O módulo de monitoramento roda como um serviço de *background*, com controle de estado (`start`, `stop`, `status`) baseado em *PID files*.
* **Idempotência e IaC:** Instalação automatizada via `install.sh` e agendamento programático no SO via integração com o `cron`.

## 🚀 Instalação

Clone o repositório e execute o instalador. O script configurará o seu ambiente de forma segura e idempotente.

\`\`\`bash
git clone https://github.com/SEU-USUARIO/prod.git ~/prod
cd ~/prod
./install.sh
source ~/.bashrc
\`\`\`

## 🛠️ Comandos Disponíveis

O framework possui os seguintes plugins nativos:

* `prod start`: Inicializa o ambiente de trabalho (abre aplicações baseadas no `.env`).
* `prod clean`: Organiza a Área de Trabalho, movendo arquivos para a pasta de Documentos.
* `prod backup`: Realiza a compressão (`tar.gz`) da pasta de trabalho atual.
* `prod status`: Exibe um relatório rápido de consumo de CPU, Memória e Disco.
* `prod monitor {start|stop|status}`: Gerencia o Daemon de monitoramento contínuo em *background*, emitindo alertas via notificações do sistema caso os limites sejam ultrapassados.
* `prod schedule`: Injeta as rotinas de `clean` e `backup` no `cron` do sistema operacional para execução autônoma.

## 🧩 Como criar um novo Plugin

Adicionar um novo comando é simples. Crie um arquivo `.sh` na pasta `plugins/`:

\`\`\`bash
# Exemplo: ~/prod/plugins/hello.sh
#!/bin/bash
source "$PROD_HOME/core/logger.sh"

log_info "Executando o novo plugin customizado!"
echo "Olá, $USER!"
\`\`\`
Dê permissão de execução (`chmod +x plugins/hello.sh`) e ele já estará disponível rodando `prod hello`.
