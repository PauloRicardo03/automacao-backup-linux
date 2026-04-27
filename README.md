# Automação de Backup para Servidor Web (Bash Script)

## Sobre o Projeto
Este projeto foi desenvolvido para automatizar a rotina de backup de um servidor web (simulando o ambiente do site da **RCF Assessoria Contábil**). O script realiza a compactação de diretórios críticos, organiza os arquivos por data e gera logs detalhados para garantir a integridade dos dados.

## Tecnologias e Ferramentas
* **Linguagem:** Shell Script (Bash)
* **Sistema Operacional:** Linux (Ubuntu Server 24.04)
* **Acesso Remoto:** SSH via PuTTY
* **Comandos Utilizados:** `tar` (compactação), `date` (versionamento), `mkdir`, `chmod` e redirecionamento de logs.

## Como Funciona
1. O script identifica o diretório de origem (`/var/www/html/rcf-website`).
2. Compacta os arquivos em um formato `.tar.gz` com o carimbo de data e hora.
3. Move o arquivo para o diretório seguro `/backup/web_backups`.
4. Registra cada etapa (Sucesso ou Falha) no arquivo de log em `/var/log/backup_web.log`.

## Configuração do Agendador (Cron)
Para automação total, o script pode ser configurado no `crontab` para rodar diariamente:
`0 2 * * * /home/paulo/backup_web.sh`

## Aprendizados Técnicos
* Manipulação de variáveis de ambiente no Linux.
* Gerenciamento de permissões de arquivos (`chmod`).
* Tratamento de erros e verificação de saída de comandos (`$?`).
* Administração de servidores remotos via linha de comando.
