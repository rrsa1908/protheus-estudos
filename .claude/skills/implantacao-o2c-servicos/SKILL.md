---
name: implantacao-o2c-servicos
description: Implantação e diagnóstico do ciclo O2C (contrato → medição → pedido → NFS-e → título → cobrança → recebimento → contabilização) do Protheus em empresas de serviços. Use quando o Robson falar em implantar ou revisar faturamento de serviços, contratos e medições (GCT), NFS-e, contas a receber, cobrança, retenções de ISS/IR/PIS/COFINS/CSLL/INSS, "O2C", "order to cash", "contract to cash", levantamento com cliente, fit-gap, checklist de parametrização, roteiro de testes ou diagnóstico de uma base Protheus de cliente.
---

# Implantação do O2C de serviços

Base de conhecimento: `C:\TOTVS\estudos\o2c-servicos-blueprint.md`. Ler a seção pertinente antes de responder.
Diagnóstico: `C:\TOTVS\tools\diagnostico\o2c_servicos.sql` (Q01–Q14, só SELECT).

## Como agir

1. **Levantamento com cliente:** usar o questionário da Seção 3 (L01–L15). Para cada resposta, apontar a configuração correspondente. Não sugerir customização antes de esgotar padrão, parâmetro e cadastro (Seção 1 de `implantacao-backoffice-servicos.md`).
2. **Escolher o modelo de faturamento** (Seção 2: recorrente fixo, por medição, por marco, avulso, reembolso) antes de falar de parametrização.
3. **Parametrização:** seguir o checklist da Seção 4. Citar só campos e rotinas que estão no blueprint ou que foram conferidos no dicionário da base em questão.
4. **Diagnóstico de base:**
   - Rodar `sqlcmd -S <servidor> -E -d <banco> -W -s "|" -f 65001 -i o2c_servicos.sql -v SUF=<sufixo> FIL=<filial> DATA=<AAAAMMDD>`.
   - Ambiente local: `SUF=990 FIL=01`.
   - Em base de cliente, só com autorização expressa do Robson e **somente leitura**. Nunca usar as conexões do projeto `dashboard_totvs` (produção da empresa).
   - Apresentar os achados em tabela: achado → consulta → leitura → ação, como na Seção 9.
   - **Dados de contratos, clientes e valores não entram nos estudos nem no repositório** (nem os da base local, que pode conter cópia do Live). O resultado do diagnóstico vai só para o próprio cliente, fora do git.
5. **Controles e KPIs:** Seções 5 e 6. **Testes:** Seção 7, sempre conferindo contrato, nota, título e contabilidade.
6. **Problema relatado:** consultar primeiro as armadilhas da Seção 8.

## Cuidados
- A ligação medição → pedido → título varia por versão (`CND_PEDIDO` ou `C5_MDCONTR`/`C5_MDNUMED`; `E1_MDCONTR` ou `E1_PEDIDO`). As consultas tratam os dois casos; ao escrever consulta nova, fazer o mesmo.
- Regras fiscais mudam (município, reforma tributária IBS/CBS). Para decisão fiscal, indicar validação com o fiscal do cliente e a TDN.
- Achado novo de campo vira linha nova na Seção 8 do blueprint e, se der para detectar por SQL, consulta nova no `o2c_servicos.sql`, testada no ambiente local.
