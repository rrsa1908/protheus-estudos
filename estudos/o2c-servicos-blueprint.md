# O2C de serviços: blueprint de implantação (uso interno)

Versão 1 · 01/12/2026 · **Documento interno** para implantações do Protheus em clientes de **serviços**.
Referência técnica: Protheus 12.1.2510. Rotinas conferidas nos menus (`*.xnu`); campos, opções e lançamentos padrão conferidos no dicionário (`SX3`, `CT5`) do ambiente local.
Consultas de diagnóstico: [`tools/diagnostico/o2c_servicos.sql`](../tools/diagnostico/o2c_servicos.sql).

> **O2C (*Order/Contract to Cash*):** todo o caminho da receita, do contrato com o cliente até o dinheiro no banco e o lançamento contábil conciliado.

---

## 0. Como usar este documento em um projeto
1. **Levantamento:** aplicar o questionário da Seção 3. Cada resposta já aponta a configuração.
2. **Diagnóstico da base** (se o cliente já usa Protheus): rodar as consultas `o2c_servicos.sql` (só leitura) e apresentar os achados. É o melhor "cartão de visita" técnico: mostra problemas reais da base em minutos.
3. **Desenho:** escolher o modelo de faturamento (Seção 2) e preencher o checklist de parametrização (Seção 4).
4. **Testes:** executar o roteiro da Seção 7.
5. **Operação:** implantar os controles (Seção 5) e os indicadores (Seção 6).

---

## 1. O fluxo e onde cada dado mora

```
 CONTRATO (GCT)                    FATURAMENTO (FAT)                 FINANCEIRO (FIN)            CONTABILIDADE
 ───────────────                   ─────────────────                 ────────────────            ─────────────
 CN9 contrato ─┐                   SC5/SC6 pedido de venda           SE1 título a receber         CT2 lançamentos
 CNA/CNB planilhas e itens         (C5_MDCONTR, C5_MDNUMED)          (E1_PEDIDO, E1_MDCONTR,      (LP 610/620 NF,
 CNF cronograma financeiro         │                                  E1_MEDNUME)                  500 título,
 CNC clientes do contrato          ▼                                  │                            520-528 baixas)
 │                                 SF2/SD2 documento de saída         ▼
 ▼                                 (F2_NFELETR, F2_CHVNFE,           Cobrança: boleto/PIX
 CND/CNE medição ──── encerra ──►   F2_DTLANC)                       Borderô + CNAB (SE1 E1_NUMBOR)
 CXN planilha da medição            │                                 Retorno → baixa (SE5)
 (CND_PEDIDO)                       ▼                                 │
                                   NFS-e via TSS (FISA022/SPEDNFSE)   ▼
                                   Livros fiscais (SF3)               Conciliação bancária
```

| Etapa | Rotina | Tabelas | Ligação com a etapa seguinte |
|---|---|---|---|
| Tipo de contrato | `CNTA021`/cadastros do GCT | `CN1` | Define se é fixo, semifixo ou eventual (`CN1_CTRFIX`, `CN1_MEDEVE`) e se gera previsão financeira (`CN1_VLRPRV`) |
| Contrato | `CNTA300` | `CN9`, `CNA`, `CNB`, `CNC`, `CNF` | `CN9_ESPCTR = 2` (venda); cronograma em `CNF` |
| Medição | `CNTA121` (ou `CNTA260`, gerar medições em lote) | `CND`, `CNE`, `CXN` | Ao encerrar, gera o pedido (`CND_PEDIDO` e/ou `C5_MDCONTR`+`C5_MDNUMED`) |
| Reajuste | `CNTA310` | `CN9_INDICE`, `CN9_DTREAJ`, `CN9_PERI` | Índices em `CNTA070`/`CNTA080` |
| Pedido de venda | `MATA410` | `SC5`, `SC6` | Liberação (`MATA440`), crédito (`MATA450`) |
| Documento de saída | `MATA460A` (exclusão: `MATA521A`) | `SF2`, `SD2`, `SF3` | TES define financeiro (`F4_DUPLIC`), ISS e PIS/COFINS |
| NFS-e | `FISA022` / `SPEDNFSE` (monitor), via TSS | `SF2` (`F2_NFELETR`, `F2_CODNFE`) | URL do TSS em `MV_SPEDURL` |
| Título a receber | gerado pela NF; manutenção `FINA040`/`FINA740` | `SE1` | Natureza, retenções (`E1_ISS`, `E1_IRRF`, `E1_PIS`, `E1_COFINS`, `E1_CSLL`, `E1_INSS`) |
| Cobrança | Arquivo `FINA150`, instrução `FINA151`, boleto `FINR600`, PIX `FINA890` | `SE1`, `SEA` | Situação da cobrança (`FINA022`) |
| Recebimento | Retorno `FINA200`, baixa `FINA070`/`FINA110`, compensação `FINA330`, renegociação `FINA045`, liquidação `FINA460` | `SE5` | Conciliação de recebimentos `FINA918` |
| Inadimplência | Cartas `FINA810`/`FINA811`, Serasa `FINA770`, PDD `FINA650` | — | LP `51A` (provisão) |
| Contabilização | on-line pelo LP ou off-line (`CTBANFS` para documentos de saída) | `CT2` | LP 610/620 (NF), 500 (título), 520–528 (baixas), 596 (compensação) |

**Atenção:** a ligação medição → pedido muda conforme a versão. Pode estar no `CND_PEDIDO` ou só no pedido (`C5_MDCONTR`/`C5_MDNUMED`). O título nem sempre traz o contrato (`E1_MDCONTR`): use também `E1_PEDIDO`. As consultas de diagnóstico já tratam os dois casos.

---

## 2. Modelos de faturamento de serviços: qual usar

| Modelo | Exemplo | Configuração no GCT | Ponto de atenção |
|---|---|---|---|
| **A. Recorrente fixo** | Mensalidade de suporte, *outsourcing*, locação de equipe | Tipo de contrato **fixo** (`CN1_CTRFIX = 1`), cronograma mensal (`CNF`), medição automática em lote (`CNTA260`) | Reajuste anual pelo índice (`CNTA310`). Controlar parcela prevista não medida (Q02) |
| **B. Por medição / consumo** | Horas trabalhadas, chamados atendidos, m² limpos | Tipo **semifixo** (`3`) ou com medição eventual (`CN1_MEDEVE = 1`), planilha com preço unitário | Evidência da medição (relatório de horas e aceite do cliente) antes de encerrar |
| **C. Por marco (projeto)** | Implantação em fases, obra por etapa | Cronograma por evento ou etapa; medição ao concluir o marco | Reconhecimento de receita (CPC 47) por obrigação de desempenho: alinhar com a contabilidade |
| **D. Avulso, sem contrato** | Serviço pontual | Pedido direto no `MATA410` | Deve ser exceção. Se for recorrente, migrar para contrato |
| **E. Reembolso de despesas** | Viagens refaturadas ao cliente | Item separado na planilha ou pedido, com TES própria (normalmente sem ISS) | Não misturar com a receita de serviço; natureza própria |

**Regra prática:** se o cliente fatura o mesmo valor ou o mesmo cliente todo mês, o modelo é o **A**. Faturamento sem contrato é o maior gerador de receita esquecida.

---

## 3. Questionário de levantamento (pergunta → impacto na configuração)

| # | Pergunta ao cliente | Se a resposta for… | Configuração |
|---|---|---|---|
| L01 | Como os serviços são vendidos? (mensalidade, horas, projeto, avulso) | Mais de um tipo | Um **tipo de contrato** (`CN1`) por modelo (Seção 2) |
| L02 | Quem aprova o que será faturado no mês? | Gestor do contrato ou cliente | Alçada na medição; aceite anexado (Banco do Conhecimento) |
| L03 | Há reajuste? Por qual índice e quando? | IPCA, IGP-M, data-base | `CN9_INDICE`, `CN9_DTREAJ`, `CN9_PERI`; índices em `CNTA070` |
| L04 | Em quais municípios presta serviço e emite NFS-e? | Mais de um | Um teste de NFS-e por município. Código de serviço (`B1_CODISS`, `B1_TRIBMUN`) e alíquota (`B1_ALIQISS`) por serviço |
| L05 | O ISS é recolhido no município do prestador ou do tomador? Há retenção pelo cliente? | Retenção | Cliente com `A1_RECISS = 1`; TES com `F4_ISS = S`; `MV_DESCISS`/`MV_TPABISS` definem o efeito no título |
| L06 | Quais clientes retêm IR, PIS, COFINS, CSLL, INSS? Há órgãos públicos? | Sim | Cliente: `A1_RECIRRF`, `A1_RECPIS`/`A1_RECCOFI`/`A1_RECCSLL` (S/N/**P = empresa pública**), `A1_RECINSS`, `A1_ABATIMP`. Serviço: `B1_IRRF`, `B1_PIS`, `B1_COFINS`, `B1_CSLL`, `B1_INSS`. Momento da retenção: `MV_BX10925` |
| L07 | Regime de PIS/COFINS da empresa (cumulativo ou não cumulativo)? | — | CST e cálculo na TES (`F4_PISCOF`, `F4_CSTPIS`, `F4_CSTCOF`); EFD-Contribuições |
| L08 | Como cobra? (boleto, PIX, depósito, débito automático) Em quais bancos? | Boleto/PIX | Layout CNAB por banco (`FINA150`/`FINA200`); PIX (`FINA890`) |
| L09 | Qual a régua de cobrança? Usa Serasa ou protesto? | Sim | Cartas (`FINA810`), Serasa (`FINA770`) |
| L10 | Concede crédito com limite? | Sim | `A1_LC`, `A1_VENCLC`, `A1_RISCO`; análise de crédito `MATA450` |
| L11 | Como reconhece receita de projetos? (por marco, % de execução) | % execução | Validar com a contabilidade antes de desenhar (pode exigir apropriação por competência) |
| L12 | Fatura despesas reembolsáveis? | Sim | Modelo E; TES e natureza próprias |
| L13 | A receita precisa sair por centro de custo, projeto ou contrato? | Sim | Entidades contábeis na planilha do contrato e no LP; rateio `CNZ` |
| L14 | Quantas notas por mês? Prazo para emitir após o fechamento da medição? | Alto volume | Medição em lote (`CNTA260`); faturamento em lote |
| L15 | Optante do Simples ou com clientes do Simples? | Sim | `A1_SIMPNAC`; regras de retenção diferentes |

---

## 4. Checklist de parametrização

### 4.1 Cadastros-base
- [ ] **Cliente** (`CRMA980`): tipo de pessoa (`A1_TPESSOA`), inscrição municipal (`A1_INSCRM`), flags de retenção (L06), natureza financeira padrão (`A1_NATUREZ`), conta contábil (`A1_CONTA`), limite e risco de crédito, **e-mail para envio da NFS-e e do boleto** (`A1_EMAIL`).
- [ ] **Serviço** (produto, `MATA010`): `B1_TIPO` de serviço; código de serviço do ISS (`B1_CODISS`) e tributação municipal (`B1_TRIBMUN`); alíquota (`B1_ALIQISS`); flags de retenção federal; TES padrão (`B1_TS`); conta contábil (`B1_CONTA`); grupo de tributação (`B1_GRTRIB`).
- [ ] **TES de saída** (`MATA080`), uma por cenário (serviço tributado; com retenção; isento; reembolso):
  - `F4_DUPLIC = S` (**gera título**; Q14 pega o erro)
  - `F4_ESTOQUE = N`
  - `F4_ISS = S` e `F4_LFISS` (T/I/O/N)
  - `F4_PISCOF`, `F4_CSTPIS`/`F4_CSTCOF`
  - CFOP de serviço (`F4_CF`)
- [ ] **Naturezas** (`FINA010`): receita de serviço por linha; retenções (natureza do ISS em `MV_ISS`).
- [ ] **Condições de pagamento** (`MATA360`).
- [ ] **Índices econômicos** (`CNTA070`) e histórico (`CNTA080`).

### 4.2 Contratos
- [ ] Tipos de contrato (`CN1`) por modelo: `CN1_ESPCTR = 2` (venda), `CN1_CTRFIX`, `CN1_MEDEVE`, `CN1_VLRPRV`.
- [ ] Tipos de planilha (`CNL`, `CNL_MEDEVE`: conforme contrato, eventual, recorrente).
- [ ] TES na planilha do contrato (`CNB_TS`), para a medição levar a TES certa ao pedido.
- [ ] Aprovadores e grupos de aprovação (`MATA095`/`MATA114`) para contrato e medição.
- [ ] Situações e documentos obrigatórios (`CNTA210`).

### 4.3 Faturamento e NFS-e
- [ ] TSS instalado e configurado (`MV_SPEDURL`), certificado digital A1 e credenciais da prefeitura.
- [ ] Série da NFS-e/RPS por filial; espécie do documento.
- [ ] `MV_ALTPED = N` (pedido faturado não se altera).
- [ ] Regras de crédito (liberação `MATA440`/`MATA450`).

### 4.4 Financeiro
- [ ] Bancos e contas (`MATA070`), parâmetros e layouts CNAB de cobrança.
- [ ] Carteira e situação de cobrança (`FINA022`).
- [ ] PIX (`FINA890`), se usado.
- [ ] Regras de juros e multa por atraso.
- [ ] Momento das retenções (`MV_BX10925`) e vencimento do IRRF (`MV_VENCIRF`).
- [ ] Provisão para devedores duvidosos (`FINA650`) com a política da contabilidade.

### 4.5 Contabilidade
- [ ] LPs revisados para o plano de contas do cliente: 610/620 (NF), 630/632 (cancelamento), 500/505 (título), 520–528 (baixas), 596/588 (compensação), 51A (PDD).
- [ ] Contabilização on-line ou off-line (`CTBANFS`), decidida e documentada.
- [ ] `MV_PRELAN` (pré-lançamento com aprovação), se o cliente exigir.

---

## 5. Controles do O2C

| # | Risco | Controle | Tipo | Consulta / rotina | Frequência |
|---|---|---|---|---|---|
| O01 | Contrato vencido ainda faturando, ou receita perdida no vencimento | Alerta de contratos a vencer e vencidos | Detectivo | **Q01** | Semanal |
| O02 | Parcela prevista não medida (receita esquecida) | Cronograma × medições | Detectivo | **Q02** | Mensal (antes do corte) |
| O03 | Medição aprovada sem faturamento | Medições sem pedido | Detectivo | **Q03** | Diário no fechamento |
| O04 | Pedido de medição parado | Pedidos de contrato sem NF | Detectivo | **Q04** | Diário |
| O05 | Nota emitida e não autorizada | Monitor do TSS e notas sem chave/número | Detectivo | **Q05**, `SPEDNFSE` | Diário |
| O06 | Nota sem título (não cobrada) | NF × SE1; TES sem financeiro | Detectivo | **Q06**, **Q14** | Mensal |
| O07 | Receita não contabilizada | NF e títulos sem lançamento | Detectivo | **Q07**, **Q08**, **Q09** | Fechamento |
| O08 | Inadimplência crescente | Aging e régua de cobrança | Detectivo | **Q10**, `FINR133` | Semanal |
| O09 | Medido ≠ faturado ≠ cobrado | Reconciliação por contrato | Detectivo | **Q11** | Mensal |
| O10 | Retenção errada | Retenções do mês × informes dos clientes | Detectivo | **Q12**, `FINR940` | Mensal |
| O11 | Lançamento retroativo | Datas de fechamento | Preventivo | **Q13** | Mensal |
| O12 | Alteração de pedido faturado | `MV_ALTPED = N` | Preventivo | parâmetro | Configuração |
| O13 | Medição sem evidência | Aprovação da medição com aceite anexado | Preventivo | alçada GCT | Por medição |
| O14 | Medir e aprovar pela mesma pessoa | Segregação de funções | Preventivo | grupos CFG | Trimestral |
| O15 | Baixa de título sem recebimento | Baixa por retorno CNAB/PIX; baixa manual com aprovação | Preventivo | `FINA200`, `FINA070` | Por baixa |

---

## 6. Indicadores (KPIs) do O2C

| Indicador | Fórmula | Referência de mercado |
|---|---|---|
| **DSO** (prazo médio de recebimento) | Saldo de contas a receber ÷ receita do período × dias do período | Depende do setor; acompanhar a tendência |
| **Inadimplência** | Vencido > 30 dias ÷ carteira total | Meta definida com a diretoria |
| **Receita não faturada** | Parcelas previstas não medidas (Q02) em R$ | Zero no fechamento |
| **Tempo medição → NF** | Data da NF − data de encerramento da medição | ≤ 1 dia útil |
| **% NFS-e rejeitadas** | Rejeitadas ÷ emitidas | < 1% |
| **% baixas automáticas** | Baixas por CNAB/PIX ÷ total de baixas | > 90% |
| **Fechamento do O2C** | Dias úteis até concluir as conciliações do ciclo | D+2 |

---

## 7. Roteiro de testes integrados

Cada cenário deve conferir **as quatro pontas**: contrato, nota, título e contabilidade.

| # | Cenário | Resultado esperado |
|---|---|---|
| T01 | Contrato fixo mensal, medição automática (`CNTA260`) | Pedido → NF → NFS-e autorizada → título → LP 610/620/500 |
| T02 | Contrato por horas, medição manual com aprovação | Medição bloqueada até aprovar; valor = horas × preço |
| T03 | Cliente com retenção de ISS | Título líquido ou abatimento conforme `MV_DESCISS`/`MV_TPABISS`; livro com ISS retido |
| T04 | Cliente com retenção federal (IR + PIS/COFINS/CSLL) acima do limite | Retenções no título conforme `MV_BX10925` |
| T05 | Cliente órgão público (`A1_RECPIS = P`) | Retenções no regime de empresa pública |
| T06 | Reajuste anual (`CNTA310`) | Novo valor aplicado a partir da data-base; revisão registrada |
| T07 | Cancelamento de NFS-e dentro do prazo (`MATA521A`) | Nota cancelada na prefeitura; título excluído; LP de cancelamento (630/632) |
| T08 | Cobrança por boleto: remessa e retorno CNAB | Baixa automática pelo retorno; tarifas e juros lançados |
| T09 | Recebimento por PIX | Baixa conciliada |
| T10 | Renegociação de títulos vencidos (`FINA045`) | Títulos originais substituídos; novo título com juros |
| T11 | Reembolso de despesas na mesma medição | Item com TES própria, sem ISS; natureza separada |
| T12 | Fechamento do mês | **Q01 a Q14** sem pendências (ou justificadas); período bloqueado |

---

## 8. Armadilhas conhecidas do O2C

| Sintoma | Causa provável | Como achar |
|---|---|---|
| Serviço faturado e ninguém cobra | TES com `F4_DUPLIC = N` | **Q14** |
| Medição "sem pedido" que na verdade foi faturada | Ligação gravada só no pedido (`C5_MDNUMED`), não no `CND_PEDIDO` | **Q03** já trata |
| Título "sem contrato" | `E1_MDCONTR` vazio; ligação pelo `E1_PEDIDO` | **Q11** já trata |
| Contrato vencido aparece como vigente | Situação não atualizada (`CN9_SITUAC = 05` com `CN9_DTFIM` passada) | **Q01** |
| NFS-e não sai | TSS sem URL (`MV_SPEDURL`), certificado vencido ou código de serviço errado | **Q05**, **Q13** |
| Valor líquido do título diferente do esperado | Combinação de flags de retenção entre cliente, serviço e TES | **Q12** + teste T03/T04 |
| Lançamento em mês fechado | Datas de fechamento não avançadas | **Q13** |
| Cliente não aparece no TAF / Reinf | TSI só integra participante com movimento que gerou duplicata (`A1_ULTCOM`); TES sem financeiro impede | **Q14** + `taf-como-funciona.md` |
| INSS retido pelo cliente não chega ao R-2020 | Flags de INSS (`A1_RECINSS`, `B1_INSS`) ou NFS-e não autorizada antes do fechamento do Reinf | `taf-como-funciona.md` Seção 6 |

---

## 9. Como apresentar o diagnóstico ao cliente

As consultas foram validadas no ambiente local de testes. **Dados de contratos, clientes e valores não entram neste estudo**: cada diagnóstico é apresentado só ao próprio cliente, com os dados dele.

Modelo de apresentação, com os **tipos** de achado que as consultas costumam revelar:

| Tipo de achado | Consulta | Leitura para o cliente | Ação |
|---|---|---|---|
| Contrato de venda "vigente" com data final vencida | Q01 | Faturando fora da vigência ou deixando de renovar | Aditivo ou encerramento |
| Parcelas previstas e não medidas | Q02 | Receita prevista que não virou faturamento | Medir ou ajustar o cronograma |
| Medição sem pedido | Q03 | Medição não encerrada ou falha na geração | Encerrar a medição |
| Nota sem NFS-e autorizada | Q05 | Nota sem validade fiscal | Verificar TSS, certificado e código de serviço |
| Nota ou título sem contabilização | Q07, Q08, Q09 | Resultado contábil incompleto | Contabilizar antes do fechamento |
| Medido ≠ faturado ≠ cobrado | Q11 | Perda de receita ou de cobrança | Reconciliar por contrato |
| Nota de contrato com TES sem financeiro | Q14 | Serviço faturado que ninguém cobra | Corrigir a TES e gerar os títulos |
| Períodos abertos e pedido faturado alterável | Q13 | Controles O11 e O12 inexistentes | Datas de fechamento e `MV_ALTPED = N` |

---

## 10. Próximos passos
1. Validar este blueprint internamente.
2. Montar os **modelos de entrega** para o cliente: questionário (Seção 3) em planilha, checklist (Seção 4) e roteiro de testes (Seção 7) com coluna de evidência.
3. Executar o T01 a T12 no ambiente local, depois de configurar o TSS e corrigir a TES de serviço.
4. Replicar o formato para os outros ciclos: **P2P** (compras a pagamento) e **R2R** (fechamento contábil).
