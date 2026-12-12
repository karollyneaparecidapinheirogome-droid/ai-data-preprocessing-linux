#!/bin/bash
echo "=== Iniciando Pipeline de Limpeza de Dados para IA ==="

# Mantém o cabeçalho e filtra apenas registros válidos e únicos
head -n 1 raw_prompts.csv > clean_dataset.csv
grep ",valid" raw_prompts.csv | sort -u >> clean_dataset.csv

echo "Limpeza concluída! Total de registros válidos:"
tail -n +2 clean_dataset.csv | wc -l

echo "--- Distribuição por Idioma ---"
tail -n +2 clean_dataset.csv | cut -d',' -f2 | sort | uniq -c
