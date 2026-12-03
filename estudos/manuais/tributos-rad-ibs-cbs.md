# Configurar o RAD do IBS/CBS no Protheus

> Manual do consultor no padrão `estudos/modelos/manual-consultor-modelo.md`.
> Recolhimento pelo Adquirente pelo Configurador de Tributos (FISA170), com títulos no SIGAFIN (Pagar e Receber).

| Controle | |
|---|---|
| Versão | 1.0 – 2026-12-03 |
| Autor / revisor | Robson (com Claude) / — |
| Release / expedição | 12.1.2510 – Pacote acumulado Backoffice **dez/2026** |
| **Status de validação** | [x] Só documentação (TDN + manual de terceiro lido em 03/12/2026) · [ ] Validado no ambiente local · [ ] Validado em cliente |
| Tema / etapa do método | tributos › Regra de cálculo e escrituração; tributos › Testes e aprovação |
| Testes e controles ligados | R08, R09 · T03, T04, T05 |

O ambiente local ainda não tem o pacote de dez/2026 (ver `estudos/procedimentos-202612-artefatos.md`). Validar no laboratório CBS/IBS depois da atualização e mudar o status.

---

## 1. Visão geral
**O que é:** no RAD, quem **compra** paga o IBS e a CBS da nota direto ao Fisco, em vez de pagar esse valor ao fornecedor. É o caminho manual quando o split payment não se aplica: compensação, pagamento em espécie, certas transferências, ou enquanto o split não estiver em produção.

> **Por que importa:** o crédito de IBS/CBS do comprador depende do imposto da nota ter sido pago. Recolhendo ele mesmo, o comprador garante o próprio crédito.

| Lado do cliente | Documento | Carteira |
|---|---|---|
| Comprador | Documento de Entrada (`MATA103`) | Contas a Pagar |
| Fornecedor | Documento de Saída (`MATA461`) | Contas a Receber |

A **Regra Fiscal** (`F2B`) só calcula a CBS e o IBS. O título do tributo só nasce quando uma **Regra Financeira** (`FKK`) está ligada à regra fiscal no campo `F2B_RFIN`.

```mermaid
flowchart LR
  A[Documento fiscal<br/>MATA103 / MATA461] --> B[Regra fiscal F2B<br/>calcula CBS e IBS]
  B --> C{F2B_RFIN<br/>preenchido?}
  C -- Não --> D[Sem RAD<br/>títulos de tributo manuais]
  C -- Sim --> E[Regra financeira FKK<br/>FKK_FATGER]
  E --> F[1 - Competência<br/>títulos na emissão]
  E --> G[2 - Caixa<br/>títulos na baixa, valor em Retenções]
```

## 2. Pré-requisitos
- [ ] Artefatos de 07/12/2026 atualizados (AppServer, WebApp, Apps PO-UI, LIB): exigidos pelas patches novas.
- [ ] Patch do **Backoffice de dez/2026** aplicado.
- [ ] **UPDDISTR** executado. Cria os tipos de título novos na tabela genérica 05 (SX5). Se faltar algum, cadastrar no SIGACFG, tabela 05.
- [ ] **`MV_TIPIMP`** com os tipos que vão aparecer em `FKL_TIPO`:
  - separador `|`, filial em branco;
  - padrão `ISS|INS|IRF|PIS|TX |COF|CSL`;
  - **obrigatório incluir os tipos do Receber**: `CB-|BE-|BM-` (competência) ou `CBS|IBE|IBM` (caixa).
- [ ] Regras fiscais de **CBS, IBS Estadual e IBS Municipal** já calculando corretamente (`configurador-tributos-reforma.md`, seção 4).
- [ ] **Mapeamento com o fiscal:** quais fornecedores e quais clientes têm acordo de RAD.

Auditoria pronta: `tools/diagnostico/auditar_configurador.sql` **C09** (vínculo F2B_RFIN → FKK → FKL) e **C10** (STOTNF × FKK incoerentes). Consulta de conferência (só leitura; sufixo 990 no ambiente local):
```sql
-- P01 parâmetro e tipos de título
SELECT X6_VAR, X6_CONTEUD FROM SX6990 WHERE X6_VAR = 'MV_TIPIMP' AND D_E_L_E_T_ = ' ';
SELECT X5_CHAVE, X5_DESCRI FROM SX5990
 WHERE X5_TABELA = '05' AND RTRIM(X5_CHAVE) IN ('TX','CB-','BE-','BM-','CBS','IBE','IBM','PR') AND D_E_L_E_T_ = ' ';
-- P02 regras fiscais de CBS/IBS e vínculo financeiro
SELECT F2B_REGRA, F2B_DESC, F2B_TRIB, F2B_CODESC, F2B_RFIN FROM F2B990
 WHERE D_E_L_E_T_ = ' ' AND (F2B_TRIB LIKE '%CBS%' OR F2B_TRIB LIKE '%IBS%');
```

## 3. Decisões antes de começar
**A decisão principal é o fato gerador**, porque ela muda vários campos de uma vez. **Quem decide:** fiscal e financeiro do cliente. A consultoria registra a decisão na matriz de regras (controle T04).

### Contas a Pagar (comprador)
| Campo | Competência (título na emissão) | Caixa (título na baixa) |
|---|---|---|
| `CJ2_STOTNF` (escrituração) | **5** – CBS/IBS só no total da nota | **6** – CBS/IBS no total da nota e na duplicata |
| `FKK_FATGER` | 1 – Competência | 2 – Caixa |
| `FKK_VLNOTA` (Vlr. Título) | 3 – Sem ação | 1 – Subtrair |
| Título do fornecedor (exemplo da seção 6) | R$ 10.000,00 | R$ 10.934,80 |

### Contas a Receber (fornecedor)
| Campo | Competência (abatimento na emissão) | Caixa (tributo na baixa) |
|---|---|---|
| `CJ2_STOTNF` | 6 | 6 |
| Regra de Título – Tipo de movimento | 1 – Abatimento | 2 – Impostos |
| `FKL_TIPO` | `CB-`, `BE-`, `BM-` | `CBS`, `IBE`, `IBM` |
| `FKK_FATGER` | 1 – Competência | 2 – Caixa |
| `FKK_VLNOTA` | 3 – Sem ação | 1 – Subtrair |

O título a receber **sempre** nasce com o total da nota (com os tributos).

**Opcional:** com caixa, `FKK_PROVIS = 1` gera um título provisório **PR** do tributo na emissão, que vira o título do tributo na baixa. Decidir junto com o fato gerador.

## 4. Passo a passo – Aquisições (Contas a Pagar)
Cenário: o cliente compra de um fornecedor com acordo de RAD. Configuração no `FISA170`; a nota entra pelo `MATA103`.

1. **Revise as regras fiscais de CBS, IBS Estadual e IBS Municipal.** Menu: Configurador de Tributos > Regra de Cálculo – Documentos Fiscais.
   - Conferir a escrituração vinculada (`F2B_CODESC`) e o `CJ2_STOTNF` da seção 3.
   - A partir de 01/01/2027 os tributos compõem o preço: revisar a escrituração **mesmo sem RAD**.
2. **Cadastre a Regra de Título.** Regras Financeiras > Regra de Título > Incluir.
   - Tipo de movimento: **2 – Imposto**.
   - `FKL_TIPO`: **TX** (também aceita TXA, ISS, INS, INP, CID, INA ou SES).
   - Natureza e demais dados do título de tributo.
3. **Cadastre a Regra de Vencimento.** Regras Financeiras > Regra Vencimento > Incluir, com o vencimento da guia.
4. **Cadastre a Regra de Retenção.** Regras Financeiras > Regra Retenção > Incluir.
   - Cumulatividade: **1 – Não acumula**.
5. **Cadastre a Regra Financeira.** Regras Financeiras > Regra Financeira > Incluir.
   - Dados Gerais: carteira **1 – Pagar** (`FKK_CART`: 1=Pagar, 2=Receber no dicionário local; o manual de referência citava "2 – Pagar"); `FKK_FATGER` e `FKK_VLNOTA` conforme a seção 3.
   - Regras Gerais: vincular as regras de Vencimento, Título e Retenção (passos 2 a 4).
   - Contábil: usar a **Variável CTB** no valor do Lançamento Padrão.
6. **Vincule a Regra Financeira** no campo `F2B_RFIN` da regra de CBS, de IBS Estadual e de IBS Municipal. **Sem o vínculo não há RAD.**
7. **Teste** com um `MATA103` de fornecedor com RAD (evidência R09a ou R09b, seção 7).
   - Competência: título NF + títulos de CBS, IBS Estadual e IBS Municipal.
   - Caixa: só o título NF. Os tributos saem na baixa (ou no borderô), com o RAD em Retenções.

## 5. Passo a passo – Vendas (Contas a Receber)
Cenário: o cliente vende para um comprador que fará o RAD. A nota sai pelo `MATA461`.

1. **Confira o `MV_TIPIMP`.** Sem os tipos do Receber, eles não aparecem no `FKL_TIPO`.
2. **Revise as regras fiscais** de CBS, IBS Estadual e IBS Municipal, com `CJ2_STOTNF = 6`.
3. **Cadastre uma Regra de Título por tributo.** Regras Financeiras > Regra de Título > Incluir.
   - Competência: tipo de movimento **1 – Abatimento**, com `CB-` (CBS), `BE-` (IBS Estadual) e `BM-` (IBS Municipal). O "-" faz o sistema abater do título principal.
   - Caixa: tipo de movimento **2 – Impostos**, com `CBS`, `IBE` e `IBM`.
4. **Cadastre a Regra de Retenção**, com Cumulatividade **1 – Não acumula**.
5. **Cadastre a Regra Financeira.**
   - Dados Gerais: carteira **2 – Receber**; `FKK_FATGER` e `FKK_VLNOTA` conforme a seção 3.
   - Regras Gerais: vincular as regras de Título e Retenção. A documentação não cita regra de vencimento para o Receber.
   - Contábil: Variável CTB no Lançamento Padrão.
6. **Vincule a Regra Financeira** no `F2B_RFIN` de cada tributo.
7. **Teste** com um `MATA461` de cliente com RAD (evidência R09c ou R09d, seção 7).
   - Competência: título NF de R$ 10.934,80 + abatimentos `CB-`, `BE-` e `BM-`.
   - Caixa: só o título NF. Os tributos saem na baixa, com o RAD em Retenções.

## 6. Resultado esperado (exemplo numérico)
Exemplo com **alíquotas de 2027** (não as de 2026, que são CBS 0,9% e IBS 0,1%):
- nota de R$ 10.000,00;
- ICMS de 18% (R$ 1.800,00), que sai da base;
- base de IBS/CBS de R$ 8.200,00.

| Tributo | Alíquota | Valor |
|---|---|---|
| CBS | 11,3% | R$ 926,60 |
| IBS Estadual | 0,05% | R$ 4,10 |
| IBS Municipal | 0,05% | R$ 4,10 |
| **Total do RAD** | | **R$ 934,80** |

| Carteira · fato gerador | Título principal | Títulos de tributo | Na baixa |
|---|---|---|---|
| Pagar · competência | R$ 10.000,00 | CBS 926,60 + IBS E 4,10 + IBS M 4,10, na emissão | Paga R$ 10.000,00 ao fornecedor |
| Pagar · caixa | R$ 10.934,80 | Mesmos valores, na baixa | R$ 934,80 em Retenções; paga R$ 10.000,00 |
| Receber · competência | R$ 10.934,80 | Abatimentos `CB-`/`BE-`/`BM-`, na emissão | Recebe R$ 10.000,00 líquidos |
| Receber · caixa | R$ 10.934,80 | CBS/IBS (R$ 934,80), na baixa | R$ 934,80 em Retenções; recebe R$ 10.000,00 |

Para serviços (o nosso foco), a base exclui o **ISS** em vez do ICMS. Montar um exemplo próprio com o fiscal (`configurador-tributos-formulas.md`).

## 7. Evidências do teste
| ID | Cenário | Esperado | Como conferir | OK |
|---|---|---|---|---|
| R09a | Pagar · competência | SE2: NF 10.000,00 + 3 títulos TX | Consulta E01 + print do `MATA103` | [ ] |
| R09b | Pagar · caixa (com e sem PR) | SE2: NF 10.934,80; TX só depois da baixa; PR convertido | E01 antes e depois da baixa | [ ] |
| R09c | Receber · competência | SE1: NF 10.934,80 + `CB-`/`BE-`/`BM-` | Consulta E02 | [ ] |
| R09d | Receber · caixa | SE1: NF 10.934,80; tributos na baixa | E02 antes e depois da baixa | [ ] |
| R09e | Cancelamento da baixa (caixa) | TX excluídos, sem voltar a PR | E01/E02 | [ ] |

```sql
-- E01 títulos a pagar da nota de teste (trocar :DOC e :SERIE)
SELECT E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, E2_FORNECE, E2_VALOR, E2_SALDO, E2_EMISSAO
  FROM SE2990 WHERE E2_FILIAL = '01' AND E2_NUM = ':DOC' AND D_E_L_E_T_ = ' ' ORDER BY E2_TIPO;
-- E02 títulos a receber da nota de teste
SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_CLIENTE, E1_VALOR, E1_SALDO, E1_EMISSAO
  FROM SE1990 WHERE E1_FILIAL = '01' AND E1_NUM = ':DOC' AND D_E_L_E_T_ = ' ' ORDER BY E1_TIPO;
```

## 8. Cuidados
> ⚠️ **O sistema não confere se `CJ2_STOTNF` e `FKK_VLNOTA` combinam.** Com competência (`FKK_FATGER = 1`), **não** use `CJ2_STOTNF = 6` junto com `FKK_VLNOTA = 2` (soma o tributo na duplicata): o tributo entra **duas vezes** no título.

- Só funciona pelos documentos `MATA103` e `MATA461`. Incluir título direto no `FINA040` ou no `FINA050` não gera CBS/IBS.
- Nota emitida sem RAD e acordo fechado depois: os títulos de tributo e os ajustes de saldo são lançados à mão no SIGAFIN.
- A regra financeira deve alcançar **só** quem tem acordo de RAD. Restringir pelos perfis de participante; o "TODOS" vale só para o cálculo.
- **Sem RAD, só para o fluxo de caixa:** uma regra financeira com `FKK_VLNOTA = 3` gera os tributos como títulos a pagar e mostra o IVA a recolher. A nota a receber fica com o total.
- Imposto Seletivo (`SE-`, `ISE`) não é RAD. Só configurar se o cliente tiver IS.

## 9. Checklist de liberação para produção
- [ ] Pré-requisitos da seção 2 conferidos (P01 e P02).
- [ ] Fato gerador decidido e assinado pelo fiscal/financeiro (seção 3, controle T04).
- [ ] `CJ2_STOTNF` e `FKK_VLNOTA` conferidos **juntos**.
- [ ] Regra de Título com tipo de movimento e `FKL_TIPO` certos para a carteira.
- [ ] Regra de Retenção com Cumulatividade 1 – Não acumula.
- [ ] `F2B_RFIN` preenchido em CBS, IBS Estadual e IBS Municipal.
- [ ] Lançamento Padrão usando a Variável CTB.
- [ ] Evidências R09a–R09e conferidas com o exemplo da seção 6.
- [ ] Audit Trail ligado em `F2B`, `FKK`, `FKL` e `CJ2`; FISA170 restrito ao fiscal (T01 e T02).

## 10. Volta atrás
- **Desligar o RAD:** limpar o `F2B_RFIN` das regras (ou criar uma nova vigência sem o vínculo). As notas novas deixam de gerar títulos de tributo.
- **Notas já geradas com erro:** excluir ou estornar o documento e emitir de novo; se não for possível, ajustar os títulos no SIGAFIN com o aval do financeiro.
- **Não alterar** a regra vigente se já houver notas no período. Prefira uma nova vigência (boa prática 6.1.4 do estudo).

## 11. Papéis
| Atividade | Consultoria | Fiscal | Financeiro | TI |
|---|---|---|---|---|
| Decidir RAD por cliente/fornecedor | C | **A/R** | C | — |
| Decidir fato gerador e provisão | C | A | **R** | — |
| Configurar as regras | **R** | A | I | — |
| Patch, UPDDISTR, `MV_TIPIMP` | C | I | — | **R/A** |
| Testes e evidências | **R** | A | A | — |
| Lançamento Padrão | R | I | — | — (aprovação da contabilidade) |

## 12. Tabelas, campos e referências
| Tabela | Conteúdo | Campos do RAD |
|---|---|---|
| F2B | Regra de cálculo – documentos fiscais | `F2B_CODESC`, `F2B_RFIN` |
| CJ2 | Regra de escrituração | `CJ2_STOTNF` |
| FKL | Regra de título | `FKL_TIPO` |
| FKK | Regra financeira | `FKK_FATGER`, `FKK_VLNOTA`, `FKK_PROVIS` |
| SX5 (tabela 05) | Tipos de título | `CB-`, `BE-`, `BM-`, `CBS`, `IBE`, `IBM`, `TX`, `PR` |
| SE1 / SE2 | Títulos a receber / a pagar | Conferência |

**Fontes** (lidas em 03/12/2026):
- TDN – páginas de RAD do Configurador de Tributos (Pagar e Receber), `MV_TIPIMP`, Regra de Provisão de Tributos, Regras Financeiras e Fiscais, FAQ do Configurador. Lidas por meio do manual de um consultor de terceiros, que cita essas páginas; conferir direto no TDN antes de validar.
- Estudos internos: `configurador-tributos-reforma.md` (seções 4 e 6), `configurador-tributos-formulas.md`.

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | 2026-12-03 | Criação no modelo-padrão; ainda não validado em ambiente |
