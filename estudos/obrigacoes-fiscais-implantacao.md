# Entrega de obrigações fiscais numa implantação (empresa de serviços)

Versão 1 · 01/12/2026 · **Documento interno**.
Rotinas conferidas nos menus do Protheus local 12.1.2510. Complementa [`taf-como-funciona.md`](taf-como-funciona.md), [`configurador-tributos-reforma.md`](configurador-tributos-reforma.md) e [`plano-importacao-dados.md`](plano-importacao-dados.md).

> **Prazos e leiautes mudam.** As periodicidades abaixo são as usuais. **Datas de entrega devem ser conferidas no calendário oficial vigente** (RFB, SEFAZ, prefeitura) e no Calendário de Obrigações do Protheus (`GPECALOB`).

---

## 1. Por que obrigações são o maior risco de uma implantação

A primeira entrega de cada obrigação acontece **semanas depois** da virada, quando já não dá para corrigir a origem sem retrabalho. Uma falha de cadastro ou de TES no mês 1 vira:
- arquivo rejeitado no validador;
- retificação;
- divergência entre obrigações (ex.: Reinf × DCTFWeb);
- multa por atraso.

Por isso a regra deste estudo: **a obrigação é testada antes da virada, na homologação, com dados reais do cliente.**

## 2. Mapa das obrigações de uma empresa de serviços

| Esfera | Obrigação | Periodicidade usual | Onde se gera no Protheus | Alimentada por |
|---|---|---|---|---|
| Municipal | **NFS-e** | Por documento | `FISA022` / `SPEDNFSE` (monitor) via TSS | Faturamento (`MATA460A`) |
| Municipal | Declaração/escrituração do ISS (conforme o município) | Mensal | Livros e apuração do ISS (`MATR990`, `MATR912`, `MATR914`; bloco B: `FISA300`) | Livros fiscais |
| Federal | **EFD-Contribuições** (PIS/COFINS) | Mensal | Apuração `FISA001` → geração `FISA008`; conferências `FISSV005`…`FISSV021` | NF de entrada e saída, TES, natureza da receita |
| Federal | **EFD-Reinf** | Mensal (fechamento R-2099 / R-4099) | TAF: painel `TAFA552B`, períodos `TAFA503` | Notas com INSS retido (R-2010/R-2020) e pagamentos com retenção (R-4000) |
| Federal | **DCTFWeb** | Mensal | Portal do governo, alimentado pelos totalizadores do Reinf e do eSocial | Reinf + eSocial |
| Federal | **ECD** (SPED Contábil) | Anual | SIGACTB; validador `CTBS480` | Contabilidade (CT1, CVD, CT2) |
| Federal | **ECF** (IRPJ/CSLL, Lalur/Lacs) | Anual | TAF: `TAFA031`, `TAFA322`, `TAFA330` | ECD + parte B |
| Estadual | SPED Fiscal (ICMS/IPI), GIA | Mensal | `SPEDFISCAL`, `TAFRGSP` | **Só se houver operação com ICMS** (venda de mercadoria, contribuinte) |
| Reforma | Destaque de CBS/IBS e eventos da reforma | Por documento | Configurador de Tributos (`FISA170`); TAF Monitor de Eventos (`TAFA635`) | Notas (NF-e); NFS-e conforme o cronograma |

**Ferramentas de acompanhamento:**
- **Central de Obrigações** do TAF (`TAFOBRIG`);
- **Calendário de Obrigações Fiscais** (`GPECALOB`);
- apurações de retenções no Financeiro (`FINA374` PIS/COFINS/CSLL a pagar, `FINA377` INSS, `FISR050` impostos retidos por natureza).

## 3. O caminho de cada obrigação

```
 Cadastros + TES + Configurador de Tributos
        │
        ▼
 Documento (NF entrada/saída, título, baixa)  ──►  Livros fiscais (SF3/SFT)
        │                                                │
        │                                                ├─► Apuração (ISS, PIS/COFINS) ─► EFD-Contribuições ─► PVA ─► RFB
        │                                                │
        ├─► TSI ─► TAF (C20/C30/C35) ─► eventos Reinf ─► TSS ─► governo ─► totalizador ─► DCTFWeb
        │
        └─► Contabilização (LP) ─► CT2 ─► ECD ─► PVA ─► RFB ─► ECF (TAF)
```

**Em toda obrigação:** gerar → **validar** (PVA do governo ou validador do Protheus) → corrigir na **origem** (cadastro, TES, documento), nunca no arquivo → transmitir → **guardar recibo** → **conciliar** com a contabilidade e o financeiro.

## 4. Simulação em três níveis

| Nível | O que é | Quando | Ferramenta |
|---|---|---|---|
| **1. Prontidão (seca)** | Os campos que a obrigação exige estão preenchidos? | A partir do ensaio de carga E1, em todo ensaio | `tools/migracao/simular_obrigacoes.sql` (S01–S10) |
| **2. Geração e validação** | Gerar o arquivo real com um mês de movimento da homologação e passar no PVA / validador | Ensaio E2 e testes integrados | `SPEDFISCAL`, `FISA008`, `CTBS480`; TAF para Reinf |
| **3. Transmissão em ambiente de testes** | Enviar ao ambiente de testes do governo (Reinf e eSocial têm "produção restrita"; NFS-e conforme a prefeitura) e receber retorno | Antes da virada | TSS + TAF com `MV_TAFAMBR = 2` |

**"Entrega sombra" (prática recomendada):** no 1º e no 2º mês depois da virada, gerar cada obrigação em paralelo, antes do prazo, com tempo para corrigir a origem. Se houver legado, comparar os totais com o que o legado entregaria.

### Verificações da simulação de prontidão (`simular_obrigacoes.sql`)
| # | Obrigação / uso | Verifica |
|---|---|---|
| S01 | NF-e/NFS-e: destinatário | Endereço, bairro, município IBGE, CEP, país Bacen, e-mail, contribuinte e IE |
| S02 | NFS-e: serviço | Código de tributação municipal, alíquota do ISS, **NBS** |
| S03 | SPED/EFD 0150 | Nome, CNPJ/CPF, país Bacen, município, endereço de clientes e fornecedores |
| S04 | SPED/EFD 0200 | Descrição, unidade, tipo, NCM (mercadoria) ou código LC 116 (serviço), conta contábil |
| S05 | EFD-Contribuições: TES | CST de PIS/COFINS, natureza da receita, CST do ISS, TES de serviço que gera financeiro |
| S06 | Reinf R-2010/R-2020 | Tipo de serviço (tabela 06) nos serviços com INSS |
| S07 | Reinf R-4000 | Natureza de rendimento nas naturezas financeiras com retenção |
| S08 | ECD | Natureza da conta SPED, conta superior, **vínculo com o plano referencial** |
| S09 | Reforma | CBS/IBS cadastrados no Configurador; parâmetro de ativação |
| S10 | Infraestrutura | URL do TSS, integração com o TAF, ambientes de transmissão |

**Pendências típicas que a simulação revela** (vistas no ambiente local):
- clientes sem e-mail, sem país Bacen e sem definição de contribuinte do ICMS;
- TES de saída sem CST de PIS/COFINS;
- TES de serviço sem financeiro;
- contas analíticas sem conta referencial;
- CBS/IBS não cadastrados com a reforma ativa;
- TSS sem URL.

Nenhuma delas é campo obrigatório no dicionário, e todas travam uma obrigação.

## 5. Roteiro de testes de obrigações (homologação)

| # | Teste | Resultado esperado |
|---|---|---|
| F01 | Emitir NFS-e de cada serviço e de cada município de prestação | Autorizada; ISS e retenções corretos no XML |
| F02 | Nota de serviço tomado com INSS retido | Livro, título e evento **R-2010** coerentes |
| F03 | Nota de serviço prestado com INSS retido pelo cliente | Evento **R-2020** coerente |
| F04 | Pagamento a fornecedor PJ com IR/PIS/COFINS/CSLL retidos | Evento **R-4020** com a natureza de rendimento certa no período da baixa |
| F05 | Fechar o Reinf do mês (R-2099/R-4099) no ambiente de testes | Totalizador recebido; valores = apuração do Financeiro (`FINA374`, `FINA377`) |
| F06 | Apurar e gerar a EFD-Contribuições do mês | Arquivo validado no PVA; débitos = contabilidade; conferências `FISSV0xx` sem divergência |
| F07 | ECD de um período de teste | Passa no validador (`CTBS480`) e no PVA; plano referencial completo |
| F08 | Nota com CBS/IBS (2026: informativo) | Destaque correto; `C35` no TAF; evento da reforma quando aplicável |
| F09 | Cancelamento de NFS-e e retificação de evento Reinf | Nova versão com recibo anterior; livros estornados |
| F10 | Mês completo em "entrega sombra" | Todas as obrigações geradas e validadas antes do prazo |

## 6. Controles e governança

| # | Controle | Como |
|---|---|---|
| G01 | Calendário de obrigações com responsável e substituto | `GPECALOB` / `TAFOBRIG` + agenda da área fiscal |
| G02 | Período fiscal fechado depois da entrega | `MV_DATAFIS` avançada; Reinf fechado (R-2099/R-4099) |
| G03 | Correção sempre na origem | Proibido editar arquivo gerado; correção no cadastro, TES ou documento, depois regerar |
| G04 | Conciliação mensal tripla | Apuração (fiscal) = contabilidade (CT2) = guias pagas (financeiro) |
| G05 | Reinf × DCTFWeb | Totalizadores do Reinf conferidos antes de transmitir a DCTFWeb |
| G06 | Recibos guardados | Recibo de cada entrega arquivado por período |
| G07 | Mudança de leiaute ou legislação | Expedição contínua aplicada em homologação, com F01–F10 repetidos antes de produção |
| G08 | Ambiente de transmissão certo | Homologação **sempre** com ambiente de testes (`2`); produção com `1`, conferido na virada |

## 7. Checklist de prontidão para a virada

- [ ] TSS instalado, com certificado A1 válido e `MV_SPEDURL` configurado.
- [ ] Credenciais da NFS-e em cada município; NFS-e de teste autorizada (F01).
- [ ] TAF configurado (Wizard, TSI ou Smart Schedule) e participantes integrados.
- [ ] Reinf: R-1000 enviado; períodos abertos; F02–F05 aprovados no ambiente de testes.
- [ ] EFD-Contribuições: TES com CST e natureza da receita; F06 validado no PVA.
- [ ] ECD: plano de contas com natureza SPED e conta referencial; F07 aprovado.
- [ ] Configurador de Tributos com CBS/IBS na vigência correta (F08).
- [ ] `simular_obrigacoes.sql` sem pendência crítica.
- [ ] Calendário de obrigações com responsáveis; "entrega sombra" agendada para os meses 1 e 2.
