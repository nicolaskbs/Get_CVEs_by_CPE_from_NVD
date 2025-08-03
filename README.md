## Pré-requisitos:

1 - jq instalado (processador JSON):
    
    sudo apt install jq

2 - curl instalado

    sudo apt install curl

3- Conexão com internet

## Como usar:

1 - Clone o repositório

2 - Torne o arquivo executável
    
    chmod +x get_cves.sh

3 - Execute com o CPE desejado
    
    ./get_cves.sh 'cpe:2.3:o:microsoft:windows_vista:-:*:*:*:-:*:x64:*'
