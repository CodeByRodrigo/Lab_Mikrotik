
# MikroTik Network Lab

Laboratório prático de redes desenvolvido com MikroTik RouterOS (CHR) e GNS3, com foco em segmentação de redes, configuração de firewall e controle de tráfego.

## 🎯 Objetivo

Simular um ambiente de rede para praticar configurações, compreender a comunicação entre diferentes segmentos e aplicar regras de segurança utilizando MikroTik RouterOS.

## 🛠️ Tecnologias utilizadas

- MikroTik RouterOS (CHR)
- GNS3
- VLANs (802.1Q)
- DHCP
- Firewall Filter Rules
- NAT

## ⚙️ Implementações

- Configuração de interfaces e endereçamento IP.
- Criação e configuração de VLANs.
- Segmentação lógica da rede.
- Configuração de servidor DHCP.
- Implementação de regras de firewall.
- Controle de tráfego entre segmentos.
- Configuração de NAT para acesso à internet.

## 🧪 Testes realizados

- Testes de conectividade entre dispositivos.
- Verificação de comunicação entre VLANs.
- Testes de bloqueio e liberação de tráfego.
- Validação das regras de firewall.
- Testes de acesso à internet.

## 🗺️ Topologia do laboratório

![Topologia do laboratório](images/topology.png)

## 📂 Estrutura do projeto

```text
Lab_Mikrotik/
├── config/
│   └── lab-mikrorik.rsc
├── images/
│   └── topology.png
├── LICENSE
└── README.md
```

## ⚙️ Arquivo de configuração

O diretório `config/` contém o arquivo de exportação da configuração do MikroTik RouterOS utilizado no laboratório.

O arquivo `.rsc` reúne as configurações de interfaces, VLANs, DHCP, firewall e NAT.

## 📚 Ambiente

Laboratório virtual desenvolvido no GNS3 para fins de estudo e prática em redes de computadores e infraestrutura de TI.
