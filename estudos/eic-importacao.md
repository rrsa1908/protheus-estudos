# EIC – Easy Import Control (SIGAEIC)

Estudo de 01/12/2026, montado a partir do **dicionário e do menu do Protheus local** (release 12.1.2510, grupo 99, filial 01). Consultas só de leitura em `SX2990`, `SX3990` e `SX6990`, e no menu `Protheus_Data\system\sigaeic.xnu`.

O EIC controla **todo o processo de importação**: da solicitação interna ao custo final do item nacionalizado, passando por pedido ao exterior, licença, embarque, registro aduaneiro (DI ou DUIMP), despesas, câmbio e nota fiscal de entrada.

## 1. Situação no ambiente local

| Item | Situação |
|---|---|
| Dicionário | Completo: **113 tabelas** (`SW*`, `EI*`, `SY*`) e **2.529 campos** |
| Menu | `sigaeic.xnu`, de 26/09/2025, com 215 itens |
| Parâmetros | **333** (`MV_EASY*`, `MV_EIC*`, `MV_AVG*`) |
| Tabelas físicas no banco | Só **6**: `SW2` (vazia), `SY1`, `SY6`, `SYA`, `SYD` e `SYP`. O Protheus cria as demais no primeiro uso da rotina. |
| NCM (`SYD`) | **10.338 códigos** carregados |
| Movimento | Nenhum: o EIC nunca foi usado neste ambiente |

**Integração já configurada:**
- `MV_EASY = S`: integra Compras e Importação.
- `MV_EASYFIN = S`: integra o EIC com o Financeiro.
- `MV_EASYFPO = S` e `MV_EASYFDI = S`: geram previsões de despesas e impostos no Financeiro, na fase do PO e da DI.

## 2. O fluxo, com rotinas e tabelas

Os nomes das rotinas vêm do menu do ambiente.

| # | Etapa | Rotina(s) | Tabelas | O que é |
|---|---|---|---|---|
| 1 | **Solicitação de Importação (SI)** | `EICSI400` | `SW0` capa / `SW1` itens | Pedido interno do que importar (item, quantidade, centro de custo, data desejada) |
| 2 | **Cotação** (opcional) | `EICQC210` | `SWR` / `SWS` / `SWT` | Cotação de preços com fornecedores do exterior |
| 3 | **Purchase Order (PO)** | `EICPO400` (manutenção), `EICPO150` (impressão), `EICPO570` (proforma) | `SW2` capa / `SW3` itens | Pedido ao exportador: moeda, incoterm, origem e destino, condição de pagamento. `W2_PO_SIGA` liga ao pedido de compras do SIGACOM |
| 4 | **Licença de Importação (PLI/LI)** | `EICGI400` (PLI), `EICGI401` (LI), `EICDI100` (Siscomex Web) | `SW4` / `SW5`, `SWP`, `SWV` (lotes) | Anuência dos órgãos quando o NCM exige |
| 5 | **Embarque** | `EICDI501`, `EICGI600` (follow-up), `EICPO552`/`EICPO556` (shipping instructions) | `SW6` (capa do processo) | O processo de desembaraço é identificado pelo **HAWB** (`W6_HAWB`), com conhecimento de embarque (house/master), datas de embarque, ETA e atracação |
| 6 | **Invoice** | `EICIV110`, `EICEV100` (invoice antecipada) | `SW9` capa / `SW8` itens | Fatura comercial do exportador, em moeda e com taxa (`W9_TX_FOB`) |
| 7 | **Numerário** | `EICNU400`, `EICCA150` (adiantamento ao despachante) | `EIC` | Adiantamentos para pagar as despesas do desembaraço |
| 8 | **Desembaraço: DI ou DUIMP** | `EICDI502` (manutenção), `EICDU100` (integração DUIMP), `EICDI154` (recebimento), `EICDI160` (instrução de despacho) | `SW6` / `SW7` itens, `EIJ` (adições, 275 campos) | Registro aduaneiro: adições por NCM, impostos (II, IPI, PIS, COFINS, ICMS, AFRMM), base CIF, taxa fiscal |
| 9 | **Despesas** | `EICA110` (cadastro), `EICDI158` (NF de despesas) | `SYB` (cadastro), `SWD` (despesas do processo) | Frete, seguro, armazenagem, despachante, taxa Siscomex. Cada despesa define se entra na base de impostos e no rateio por peso |
| 10 | **Câmbio** | `EICAP100` (controle), `EICCC400` (cotação), `EICLC100` (carta de crédito) | `SWA` / `SWB` | Contratação e liquidação do câmbio para pagar o exportador |
| 11 | **Nota Fiscal de Entrada** | integração com Compras/Fiscal; `EICCO100` (NF de transferência) | `SWN` (itens da NF de importação) → `SF1`/`SD1` | NF de importação com impostos por item |
| 12 | **Custo e contabilização** | `EICTP25A` (pré-cálculo), `EICTP253` (desembolso realizado), `EICRCUST` (relatório de custos), `EICLC500` (lançamentos contábeis) | `EI1`/`EI2`/`EI3` (custo realizado), `EIB` (rateio NCM/peso) | Rateio das despesas no custo do item nacionalizado e lançamento na Contabilidade |

**Nacionalização (entreposto aduaneiro):** `EICNA400`, `EICPO401` e `EICDI503`.
**Acompanhamento:** série `EICTR2xx` (em negociação, aguardando embarque, atracação, DI, desembaraço) e `EICSV001` (status da importação).

## 3. Cadastros básicos (antes da primeira importação)

| Cadastro | Rotina | Tabela |
|---|---|---|
| Importadores / consignatários | `EICA005` | `SYT` |
| Compradores | `EICA010` | `SY1` |
| Despachantes | `EICA050` | `SY5` |
| Agentes transportadores | `EICA040` | `SY4` |
| Portos e aeroportos | `EICA090` | `SY9` |
| Países | `EICA100` | `SYA` |
| Incoterms | `EICA190` | `SYJ` |
| Condições de pagamento | `EICA060` | `SY6` |
| Moedas e cotação | `EICA150` / `EICA140` | `SYF` / `SYE` (taxa de venda, compra e fiscal por data) |
| NCM | `EICA130` (`EASYTEC` integra) | `SYD`: % de II, IPI, ICMS, PIS e COFINS por NCM |
| Despesas | `EICA110` | `SYB` |
| Vias de transporte | `EICCV100` | `SYQ` |
| Regime de tributação, fundamento legal | `EICSJP`, `EICA080` | — |
| Produtos, fornecedores, bancos (padrão) | `MATA010`, `MATA020`, `MATA070` | `SB1`, `SA2`, `SA6` |

## 4. DUIMP e Portal Único (mudança importante)

A **DUIMP** (Declaração Única de Importação) substitui a DI no Portal Único Siscomex. O menu deste ambiente já tem as rotinas novas:

| Rotina | Para que serve |
|---|---|
| `EICCP400` / `EICCP401` | **Catálogo de Produtos** (cadastro do produto no Portal Único) e histórico de integração |
| `EICOE400` | **Operador Estrangeiro** (o exportador cadastrado no Portal) |
| `EICAT400` | Atributos do Portal Único |
| `EICLP400` / `EICLP401` / `EICLP402` | **LPCO** (licenças, permissões, certificados) por NCM e integração |
| `EICFL100`, `EICTRB100` | Fundamento legal e regime de tributação da DUIMP |
| `EICDU100` | **Integração da DUIMP** |

Na DUIMP, o catálogo de produtos e o operador estrangeiro passam a ser **pré-requisitos** do registro. Os campos `W7_DI_NUM` e `WA_DI_NUM` já aparecem com o título "DI/DA/DUIMP". As regras exatas da 2510 devem ser confirmadas na TDN antes de simular.

## 5. Campos-chave das tabelas principais

| Tabela | Chave | Campos que mais importam |
|---|---|---|
| `SW2` PO (capa) | `W2_FILIAL+W2_PO_NUM` | `W2_PO_NUM`, `W2_PO_DT`, `W2_MOEDA`, `W2_INCOTER`, `W2_ORIGEM`/`W2_DEST`, `W2_PO_SIGA` (pedido de compras) |
| `SW3` PO (itens) | — | `W3_COD_I`, `W3_QTDE`, `W3_SALDO_Q`, `W3_PRECO`, `W3_SI_NUM`, `W3_DT_EMB`, `W3_DT_ENTR`, `W3_POSICAO` |
| `SW6` Processo (capa) | `W6_FILIAL+W6_HAWB` | `W6_HAWB`, `W6_DT_EMB`, `W6_DT_ETA`, `W6_CHEG`, `W6_HOUSE`/`W6_MAWB`, `W6_FOB_TOT`, `W6_PESO_BR`, `W6_DT_ENCE` |
| `SW7` Processo (itens) | `W7_FILIAL+W7_HAWB+W7_PO_NUM+W7_POSICAO+W7_PGI_NUM` | `W7_COD_I`, `W7_QTDE`, `W7_PRECO`, `W7_DI_NUM`, `W7_CIF`, `W7_II`, `W7_IPI`, `W7_FRETE`, `W7_CUS_FIN` (custo final) |
| `SW9`/`SW8` Invoice | `W8_FILIAL+W8_HAWB+W8_INVOICE+W8_PO_NUM+W8_POSICAO+W8_PGI_NUM` | `W9_INVOICE`, `W9_FORN`, `W9_MOE_FOB`, `W9_TX_FOB`, `W9_FOB_TOT`, `W8_ADICAO` |
| `EIJ` Adições | `EIJ_FILIAL+EIJ_HAWB+EIJ_ADICAO+EIJ_PO_NUM+EIJ_IDWV` | `EIJ_TEC` (NCM), `EIJ_VLMLE`, `EIJ_VFREMN`, `EIJ_VSEGMN`, `EIJ_ALI_II` e demais alíquotas |
| `SWD` Despesas | — | `WD_DESPESA`, `WD_VALOR_R`, `WD_BASEADI`, `WD_TES`, `WD_DOC`/`WD_SERIE` |
| `SWB` Câmbio (itens) | — | `WB_INVOICE`, `WB_CA_NUM` (contrato), `WB_CA_TX` (taxa), `WB_CA_DT` (liquidação), `WB_FOBMOE` |
| `SWN` NF de importação | — | `WN_HAWB`, `WN_DOC`/`WN_SERIE`, `WN_PRODUTO`, `WN_TEC`, `WN_VALOR`, `WN_VALIPI`, `WN_VALICM`, `WN_VLRPIS`, `WN_VLRCOF` |
| `SYD` NCM | `YD_FILIAL+YD_TEC+YD_EX_NCM+YD_EX_NBM+YD_DESTAQU` | `YD_TEC`, `YD_DESC_P`, `YD_PER_II`, `YD_PER_IPI`, `YD_ICMS_RE`, `YD_PER_PIS`, `YD_PER_COF` |

Ligação entre as tabelas: a **SI** (`W1_SI_NUM`) vira **PO** (`W3_SI_NUM`), o PO entra no **processo HAWB** (`W7_PO_NUM`, `W7_HAWB`), que recebe **invoices** (`W8_HAWB`), **adições** (`EIJ_HAWB`), **despesas** e **câmbio**, e termina na **NF** (`WN_HAWB`).

## 6. Parâmetros que vale conhecer

Valores atuais deste ambiente:

| Parâmetro | Valor | Significado |
|---|---|---|
| `MV_EASY` | S | Compras e Importação integrados |
| `MV_EASYFIN` | S | EIC integrado com o Financeiro |
| `MV_EASYFPO` | S | Previsões de despesas e impostos no Financeiro, na fase do PO |
| `MV_EASYFDI` | S | Previsões de despesas na fase da DI |
| `MV_EASYFCA` | N | Não gera títulos provisórios no câmbio |
| `MV_EIC0007` | .F. | Tratamento de encerramento do desembaraço desligado |
| `MV_EIC0016` | .T. | Rateia despesa que é base de imposto |
| `MV_EIC0021` | F | Forma de rateio das despesas da DI |
| `MV_EIC0026` | .F. | O IPI da importação compõe o custo |
| `MV_EIC0027` | .F. | Não calcula PIS e COFINS na NFT |
| `MV_EASYWF` | .F. | Workflow do Easy desligado |

Para ver todos: `SELECT X6_VAR, X6_CONTEUD, X6_DESCRIC FROM SX6990 WHERE D_E_L_E_T_=' ' AND (X6_VAR LIKE 'MV_EIC%' OR X6_VAR LIKE 'MV_EASY%' OR X6_VAR LIKE 'MV_AVG%')`.

## 7. Integrações com os outros módulos

- **Compras (SIGACOM):** o PO do EIC pode nascer de ou gerar um pedido de compras (`W2_PO_SIGA`).
- **Financeiro (SIGAFIN):** títulos provisórios e definitivos de invoice, despesas e câmbio (`MV_EASYFIN`).
- **Fiscal (SIGAFIS) e Estoque (SIGAEST):** a NF de importação gera `SF1`/`SD1`, livros fiscais e a entrada no estoque.
- **Contabilidade (SIGACTB):** lançamentos pela `EICLC500` e pelos eventos contábeis (`ECOA002`).
- **Ativo Fixo (SIGAATF):** máquina importada para uso próprio vira bem na **SN1**. O custo final do EIC (CIF + impostos não recuperáveis + despesas) é a base do valor de aquisição. Ponte direta com o estudo de Ativo Fixo.

## 8. Roteiro para simular uma importação no ambiente local

Não executado. Cada passo grava dados, então só com pedido do Robson.

1. **Cadastros:** importador (`SYT`), despachante, porto, país, incoterm, moeda com cotação do dia (`SYE`), uma despesa de frete e uma de armazenagem (`SYB`), e um produto com NCM preenchido (`B1_POSIPI`) que exista na `SYD`.
2. **SI** (`EICSI400`) → **PO** (`EICPO400`) em USD, incoterm FOB.
3. **Embarque** (`EICDI501`): processo HAWB com conhecimento e datas.
4. **Invoice** (`EICIV110`) com a taxa do dia.
5. **Desembaraço** (`EICDI502`): adições, impostos e despesas.
6. **NF de entrada** e conferência: `SWN`, `SF1`/`SD1`, títulos no Financeiro, custo final em `W7_CUS_FIN`.
7. *(Opcional)* Lançar o item como bem no Ativo Fixo e conferir o valor de aquisição.

**Antes de simular:** confirmar na TDN o fluxo da DUIMP na 2510. Se o desembaraço for por DUIMP, também são pré-requisitos o catálogo de produtos (`EICCP400`) e o operador estrangeiro (`EICOE400`).

## 9. Para aprofundar
- **TDN:** documentação do SIGAEIC e da DUIMP (Portal Único).
- **Skills instaladas:** `data-dictionary-lookup` (com sufixo 990) para qualquer tabela `SW*`/`EI*`/`SY*`; `query-builder` para relatórios de processos.
- **Atenção:** os prefixos `SW*` e `SY*` não são exclusivos do EIC. Exemplo: a `SWY` é Convenção Coletiva, do RH.
