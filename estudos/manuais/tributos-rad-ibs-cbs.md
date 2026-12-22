# Configurar o RAD do IBS/CBS no Protheus

> Manual do consultor no padrão `estudos/modelos/manual-consultor-modelo.md`.
> Recolhimento pelo Adquirente pelo Configurador de Tributos (FISA170), com títulos no SIGAFIN (Pagar e Receber).

| Controle | |
|---|---|
| Versão | 1.1 – 2026-12-21 |
| Autor / revisor | Robson (com Claude) / — |
| Release / expedição | 12.1.2510 – Pacote acumulado Backoffice **dez/2026** |
| **Status de validação** | [x] Só documentação (**TDN lido direto em 21/12/2026**, página centralizadora + passo a passo Pagar e Receber + links relacionados) · [ ] Validado no ambiente local · [ ] Validado em cliente |
| Tema / etapa do método | tributos › Regra de cálculo e escrituração; tributos › Testes e aprovação |
| Testes e controles ligados | R08, R09 · T03, T04, T05 |

O ambiente local ainda não tem o pacote de dez/2026 (ver `estudos/procedimentos-202612-artefatos.md`). Validar no laboratório CBS/IBS depois da atualização e mudar o status.

**Situação do ambiente local em 21/12/2026** (consultas só de leitura):
- SX5 tabela 05 só tem `TX`, `TXA` e `PR`. Os tipos `CB-`, `BE-`, `BM-`, `CBS`, `IBE`, `IBM`, `SE-` e `ISE` **não existem**, o que confirma que o Backoffice de dez/2026 não foi aplicado.
- `MV_TIPIMP` está no padrão (`ISS|INS|IRF|PIS|TX |COF|CSL`).
- `FKK` e `FKL` estão vazias: não há nenhuma regra financeira.
- As regras de CBS/IBS de 2027 (`CP2701`–`CP2713`) não têm `F2B_RFIN`. As escriturações `CP0001` e `CP0002` já estão com `CJ2_STOTNF = 6`.
- Combos do dicionário: `FKK_CART` 1=Pagar/2=Receber; `FKK_FATGER` 1=Competência/2=Caixa; `FKK_VLNOTA` 1=Subtrair/2=Somar/3=Sem Ação; `FKK_PROVIS` 1=Sim/2=Não; `FKL_TIPMOV` 1=Abatimento/2=Impostos; `FKO_CUMULA` 1=Não Acumula.

**O que mudou na v1.1:** a v1.0 tinha sido escrita a partir de um manual de terceiro. Na leitura direta do TDN apareceram estas diferenças:
1. **`MV_TIPIMP`:** os tipos com "-" (`CB-`, `BE-`, `BM-`) **não** precisam constar no parâmetro, porque o sistema já os trata como abatimento. Só os tipos sem "-" (`CBS`, `IBE`, `IBM`) precisam ser incluídos.
2. Foi incluído o **acerto posterior** (nota emitida sem RAD), na seção 8.
3. Foi incluída a função **`FinSldIVA`**, que envia o valor líquido no CNAB, na seção 8.
4. Foram incluídos os cuidados da Regra de Título (participante, prefixo), dos códigos reservados e do versionamento, na seção 8.
5. Foram incluídos os resumos dos links relacionados do TDN, na seção 13.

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
  - separador `|`, abrangência global (filial em branco);
  - padrão `ISS|INS|IRF|PIS|TX |COF|CSL` (o `TX` do Pagar já está no padrão);
  - Receber com fato gerador **caixa**: incluir `CBS|IBE|IBM`;
  - Receber com fato gerador **competência**: `CB-`, `BE-` e `BM-` **não precisam** constar, porque tipos com "-" ficam disponíveis automaticamente como abatimento (TDN do `MV_TIPIMP`, item 03). Basta que existam na tabela 05.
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

**Opcional:** com caixa, `FKK_PROVIS = 1` gera um título provisório **PR** do tributo na emissão, para dar previsão ao fluxo de caixa. Na baixa do título principal, o PR vira o título do tributo (TX). Se a baixa for estornada, os TX são excluídos e **não voltam a PR**; uma nova baixa gera novos TX (TDN, Regra de Provisão de Tributos). Decidir junto com o fato gerador.

**Outras decisões:**
- **Quem recebe o título do tributo:** o órgão (fornecedor União/Estado/Município) entra na Regra de Título (Participante e Loja). Ver o cuidado da seção 8.
- **Código das regras:** os códigos de 000001 a 500000 da Regra Financeira são reservados à TOTVS. Usar uma faixa própria a partir de **500001**.
- **Contabilização:** a Variável CTB de cada regra financeira vai no campo Valor do Lançamento Padrão. Combinar o LP com a contabilidade.

## 4. Passo a passo – Aquisições (Contas a Pagar)
Cenário: o cliente compra de um fornecedor com acordo de RAD. Configuração no `FISA170`; a nota entra pelo `MATA103`.

1. **Revise as regras fiscais de CBS, IBS Estadual e IBS Municipal.** Menu: Configurador de Tributos > Regra de Cálculo – Documentos Fiscais.
   - Conferir a escrituração vinculada (`F2B_CODESC`) e o `CJ2_STOTNF` da seção 3.
   - A partir de 01/01/2027 os tributos compõem o preço: revisar a escrituração **mesmo sem RAD**.
2. **Cadastre a Regra de Título.** Regras Financeiras > Regra de Título > Incluir.
   - Tipo de movimento: **2 – Imposto**.
   - `FKL_TIPO`: **TX** (também aceita TXA, ISS, INS, INP, CID, INA ou SES).
   - **Participante e Loja: o fornecedor do órgão arrecadador.** Em branco, o TX sai em nome do fornecedor da nota (seção 8).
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

1. **Confira o `MV_TIPIMP` e a tabela 05.** No caixa, `CBS|IBE|IBM` precisam estar no parâmetro. Na competência, `CB-`/`BE-`/`BM-` só precisam existir na tabela 05.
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

- Só funciona pelos documentos `MATA103` e `MATA461`. O RAD precisa estar ligado a um documento fiscal eletrônico (NF-e, NFS-e, CT-e...) para a Receita/Comitê Gestor ligar o débito do fornecedor ao crédito do comprador. Incluir título direto no `FINA040` ou no `FINA050` não gera CBS/IBS.
- **Acerto posterior** (nota emitida sem RAD e acordo fechado depois). As sugestões do TDN são:
  - Pagar: incluir no `FINA050` os títulos **TX** de CBS e IBS e baixar o saldo residual do título do fornecedor (o valor do RAD) com um **Motivo de Baixa que não gera movimento bancário**.
  - Receber, opção 1: incluir no `FINA040` os **abatimentos** de CBS e IBS, para o saldo ficar igual ao valor líquido pago pelo cliente.
  - Receber, opção 2: baixar o saldo residual com um Motivo de Baixa sem movimento bancário.
  - Cadastrar esse motivo de baixa **antes** do go-live.
- **Regra de Título – Participante e Loja:** não são obrigatórios, mas o TDN recomenda preencher. Em branco, o sistema decide sozinho:
  - mesma carteira da regra financeira: usa o participante do documento. **No Pagar, o TX sairia em nome do próprio fornecedor da nota.**
  - carteira diferente: cria um participante automático com o código do tributo.
  - → Preencher com o fornecedor do órgão arrecadador.
- **Regra de Título – Prefixo:** com uma Regra de Retenção vinculada (o caso do RAD), o título do tributo usa sempre o prefixo do título principal.
- **Regras vinculadas não podem ser alteradas.** Para mudar, criar uma nova regra (de título, vencimento ou retenção) e vinculá-la à Regra Financeira, o que gera uma nova versão. As vigências de um mesmo tributo não podem se sobrepor: ajustar a data final da regra atual **antes** de criar a nova.
- **`FKK_VLNOTA` só vale com Tipo de Movimento = Impostos.** No abatimento (Receber competência), deixar `3 – Sem Ação`.
- **Vencimento no caixa:** com fato gerador caixa, o vencimento do tributo é calculado a partir da data da baixa (database). O campo de data base de emissão só vale para competência. Conferir os dias úteis da regra (dia, tipo de dia, data válida).
- **Parcelamento (`FKK_PARCEL`):** não se aplica a títulos de recolhimento ligados direto ao documento fiscal. Testar notas com mais de uma parcela.
- **Antecipações (`FKK_ADTO`):** com `1 – Retém`, o `MV_PABRUTO` decide se o adiantamento entra pelo bruto ou pelo líquido.
- **Aba Tributos da Regra Financeira (`FOO_CODIGO`):** a tabela de siglas fixas do TDN (IRF, PIS, COF, CSL, INSS, ISS...) não tem CBS/IBS. **Pendente:** conferir no F3, depois do pacote de dez/2026, qual sigla usar para CBS, IBS Estadual e IBS Municipal.
- **Mesmo tributo com alíquotas diferentes na mesma nota:** cada regra financeira precisa de um tipo de título exclusivo, senão só uma retenção é considerada. No RAD do Pagar, CBS, IBS Estadual e IBS Municipal usam `TX` por serem tributos diferentes, mas o teste R09a deve mostrar **três** TX.
- **CNAB com valor líquido (fato gerador caixa):** a função `FinSldIVA(cAliasTit)` devolve o saldo pendente de IVA em caixa (CBS + IBS + IS) do título posicionado em SE1 ou SE2. Ela devolve 0 se o título não tiver rastro na FK7. Usar no layout do CNAB como `E1_SALDO - FinSldIVA("SE1")`. Fonte: `backoffice.fin.taxconfigurator.iva.tlpp`.
- A regra financeira deve alcançar **só** quem tem acordo de RAD. Restringir pelos perfis de participante; o "TODOS" vale só para o cálculo.
- **Sem RAD, só para o fluxo de caixa:** uma regra financeira com `FKK_VLNOTA = 3` gera os tributos como títulos a pagar e mostra o IVA a recolher. A nota a receber fica com o total.
- Imposto Seletivo (`SE-`, `ISE`) não é RAD. Só configurar se o cliente tiver IS.

## 9. Checklist de liberação para produção
- [ ] Pré-requisitos da seção 2 conferidos (P01 e P02).
- [ ] Regra de Título com Participante/Loja do órgão arrecadador (não em branco).
- [ ] Códigos de regra financeira fora da faixa TOTVS (≥ 500001).
- [ ] Motivo de Baixa sem movimento bancário cadastrado (acerto posterior).
- [ ] Sigla do tributo (aba Tributos, `FOO_CODIGO`) conferida para CBS, IBS E e IBS M.
- [ ] CNAB: decidido se usa `FinSldIVA` (só com fato gerador caixa).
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

Outras tabelas das regras financeiras: `FKN` (regra de cálculo), `FKO` (retenção), `FKP` (vencimento), `FKQ` (tributos fiscais calculados), `FOO` (tipos de impostos da regra), `FOI`/`FOJ`/`FOK` (regra × natureza/cliente/fornecedor), `FK7` (rastro do título, usado pela `FinSldIVA`). Fontes: `FISA170`, `FINA024TIT`, `FINA024VCT`, `FINA024RET`, `FINA024RFI`, `FINXRET`.

**Fontes** (TDN lido direto no Chrome em 21/12/2026; as páginas do TDN recusam leitura automática):
- [RAD – Configurador de Tributos – Regras Financeiras](https://tdn.totvs.com/display/public/PROT/RAD+%28Recolhimento+pelo+Adquirente%29+-+Configurador+de+Tributos+-+Regras+Financeiras) (página centralizadora).
- [Como configurar o RAD para aquisições (contas a pagar)](https://tdn.totvs.com/pages/viewpage.action?pageId=1150749321) e [para vendas (contas a receber)](https://tdn.totvs.com/pages/viewpage.action?pageId=1150749422).
- [Parâmetro MV_TIPIMP](https://tdn.totvs.com/pages/viewpage.action?pageId=1150172590), [FinSldIVA](https://tdn.totvs.com/pages/viewpage.action?pageId=1150170411), [Regra de Provisão de Tributos](https://tdn.totvs.com/pages/viewpage.action?pageId=1032144569).
- Seção 06 da página: [FAQ do Configurador](https://tdn.totvs.com/display/PROT/FAQ+-+Configurador+de+Tributos+-+Perguntas+e+respostas), [Configurador de Tributos – Regras Financeiras](https://tdn.totvs.com/display/PROT/Configurador+de+Tributos+-+Regras+Financeiras), [CFGTRIB – Regras Fiscais e Cargas IBS/CBS](https://tdn.totvs.com/display/PROT/CFGTRIB+-+Configurador+de+Tributos).
- Estudos internos: `configurador-tributos-reforma.md` (seções 4 e 6), `configurador-tributos-formulas.md`.

## 13. Links relacionados do TDN (resumo da leitura de 21/12/2026)
**FAQ do Configurador.** É só um índice de perguntas. As ligadas ao RAD são os dois passo a passo (Pagar e Receber) e a Regra de Provisão, já incorporados acima. Outras que podem interessar:
- impostos aglutinados;
- vencimento por quinzena;
- IRPF pela Lei 15.270/2025;
- "PISRET e COFRET é o mesmo que PIS e COFINS?";
- tipos de cumulatividade;
- provisão do IRRF no caixa.

**Configurador de Tributos – Regras Financeiras.** Visão geral do motor de retenções e dos cadastros (Título, Dedução, Tabela Progressiva, Cálculo, Vencimento, Retenção, Cumulatividade, Valores Acessórios, Regra Financeira). Pontos que valem para o RAD:
- participante e prefixo da Regra de Título;
- códigos 000001–500000 reservados;
- vigência sem sobreposição e versionamento;
- `FKK_VLNOTA` só com movimento de Impostos;
- vencimento do caixa pela data da baixa;
- `FKK_ADTO` com `MV_PABRUTO`;
- exclusão só sem vínculo com regra fiscal, fornecedor, cliente ou natureza.

Também traz o `Vlr.Min.Disp` (`FKL_VLMDIS`), só para Receber com fato gerador caixa: o tomador retém quando o tributo atinge o mínimo. Fora do RAD, nos títulos incluídos pelo Financeiro, o tributo só é calculado quando a mesma regra financeira está no fornecedor **e** na natureza.

**CFGTRIB – Regras Fiscais.** O `F2B_RFIN` (aba Financeira) é o vínculo que liga o RAD; o `F2B_CODESC` aponta a escrituração (`CJ2`).

**Cargas de Regras de Cálculo IBS/CBS** (Regra de Cálculo – Documentos Fiscais > Outras Ações > Carga Regras de Cálculo CBS/IBS):
- Cria, **só na filial logada**, os perfis `TPP001`, a base `TB0001`, as alíquotas `TA0001` (0,90%) e `TA0002` (0,10%) e as regras `TR0001` (CBSFED) e `TR0002` (IBSEST).
- As regras saem com vigência 01/01 a 31/12/**2026**, `F2B_STATUS = 1` (Em Teste) e **sem IBS Municipal**.
- A base usa fórmula manual (valor da mercadoria + frete + seguro + despesas + II − descontos − PIS − COFINS − ICMS − DIFAL − FECP − ISS − IPI).
- **Evitar os prefixos `TPP`, `TB`, `TA` e `TR`** em cadastros próprios. Rodar de novo cria só uma nova regra de cálculo, com o próximo código.
- No ambiente local, `TR0001`–`TR0003` são dessa carga.
- **Não serve para 2027:** criar regras próprias com vigência de 2027, como fazem as `CP27xx` locais.

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | 2026-12-03 | Criação no modelo-padrão; ainda não validado em ambiente |
| 1.1 | 2026-12-21 | TDN lido direto (centralizadora, Pagar, Receber e links da seção 06). Correção do `MV_TIPIMP` (tipos com "-" não precisam constar); acerto posterior; `FinSldIVA`; cuidados de participante, prefixo, códigos reservados, versionamento e vencimento no caixa; resumo dos links; situação do ambiente local |
