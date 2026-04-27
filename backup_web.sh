#!/bin/bash

# Script de Backup Automatizado para Servidor Web

# Definindo Variaveis
DATA_ATUAL=$(date +"%Y-%m-%d_%H-%M-%S")
DIRETORIO_ORIGEM="/var/www/html/rcf-website"
DIRETORIO_DESTINO="/backup/web_backups"
NOME_ARQUIVO="backup_site_$DATA_ATUAL.tar.gz"
ARQUIVO_LOG="/var/log/backup_web.log"

# Cria o diretorio de destino caso nao exista
mkdir -p "$DIRETORIO_DESTINO"

# Inicio do registro no log
echo "Iniciando backup em: $(date)" >> "$ARQUIVO_LOG"

# Execucao do comando de compactacao 
tar -czf "$DIRETORIO_DESTINO/$NOME_ARQUIVO" "$DIRETORIO_ORIGEM" 2>> "$ARQUIVO_LOG"

# Verificacao do status de saida do comando anterior 
if [ $? -eq 0 ]; then
    echo "Status: SUCESSO - Arquivo gerado: $NOME_ARQUIVO" >> "$ARQUIVO_LOG"
    echo "Tamanho do backup: $(du -sh "$DIRETORIO_DESTINO/$NOME_ARQUIVO" | cut -f1)" >> "$ARQUIVO_LOG"
else
    echo "Status: FALHA - Ocorreu um erro durante a compactacao." >> "$ARQUIVO_LOG"
fi
/
echo "Backup finalizado em: $(date)" >> "$ARQUIVO_LOG"
