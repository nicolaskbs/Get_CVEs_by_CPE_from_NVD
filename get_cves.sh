#!/bin/bash

# Verifica se o CPE foi fornecido
if [ $# -ne 1 ]; then
    echo "Uso: $0 <CPE>"
    echo "Exemplo: $0 'cpe:2.3:a:phpipam:phpipam:1.3.2:*:*:*:*:*:*:*'"
    exit 1
fi

CPE="$1"
URL="https://services.nvd.nist.gov/rest/json/cves/2.0?cpeName=$CPE"
OUTPUT_FILE="cve_list_$(echo $CPE | tr ':/.*' '____').txt"

# Faz a requisição para a API do NVD e processa a resposta
curl -s "$URL" | jq -r '.vulnerabilities[].cve.id' > "$OUTPUT_FILE" 2>&1

# Verifica se o resultado foi obtido com sucesso
if [ $? -ne 0 ] || [ ! -s "$OUTPUT_FILE" ]; then
    echo "Erro na obtenção dos CVEs! Verifique:"
    echo "1. O formato do CPE"
    echo "2. Conexão com a internet"
    echo "3. Instalação do jq (sudo apt install jq)"
    rm -f "$OUTPUT_FILE"
    exit 1
fi

echo "CVEs encontrados: $(wc -l < "$OUTPUT_FILE")"
echo "Lista salva em: $OUTPUT_FILE"
