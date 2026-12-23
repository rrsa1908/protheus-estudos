# Implantar o Faturamento (SIGAFAT) do Protheus 12 em empresa de serviços

> Estudo integral da área **"Faturamento - Protheus 12"** do TDN, feito a partir do modelo `estudos/modelos/manual-consultor-modelo.md`.
> Fonte: https://tdn.totvs.com/display/PROT/Faturamento+-+Protheus+12 (pageId 244427753) e **toda a árvore abaixo dela**, lida em 22/12/2026.
> Nada de dado real de cliente. Os números entre colchetes são pageIds do TDN.

| Controle | |
|---|---|
| Versão | 1.0 – 2026-12-22 |
| Autor / revisor | Claude (leitura e síntese) / Robson |
| Release / expedição | 12.1.2510 – expedição contínua até dez/2026 |
| **Status de validação** | [x] Só documentação (TDN) · [ ] Validado no ambiente local · [ ] Validado em cliente |
| Tema / etapa do método | o2c › Parametrização e Testes (`metodo/catalogo.json`) |
| Estudos ligados | `o2c-servicos-blueprint.md`, `configurador-tributos-reforma.md`, `configurador-tdn-p12-temas.md`, `compras-governamentais-ibs-cbs-2027.md`, `implantacao-backoffice-servicos.md` |
| Catálogos detalhados | `estudos/faturamento-tdn/01` a `07` (ver §13) |

> ⚠️ **Regra fixa da reforma:** PIS e COFINS estão extintos a partir de 01/01/2027 (a CBS os substitui). O TDN do Faturamento ainda descreve 47 parâmetros de PIS/COFINS/PCC (`MV_*10925`, `MV_TXPIS`, `MV_TXCOFIN`, `MV_RATPIS`, `MV_RATCOF`...). Eles aparecem aqui só como **⚠️ pré-2027**. Não configure cálculo nem retenção de PIS/COFINS para fatos de 2027 em diante. Em 2027, as retenções federais que sobram são IRRF e CSLL.

> ⚠️ **Nomes de parâmetro a conferir:** o próprio TDN grafa alguns nomes de dois jeitos (§8.4). O SQL Server local estava parado em 22/12/2026, então nenhum nome foi conferido no `SX6990`. Antes de configurar, rode a consulta da §2.

---

## 0. O que foi lido (mapa da fonte)

A árvore do Faturamento tem **4.596 páginas** em até 10 níveis. Foram lidas todas, uma por vez, pelo Chrome do notebook 1.

| Resultado da leitura | Páginas |
|---|---|
| Com conteúdo | 1.849 |
| Quase vazias (só título ou índice) | 197 |
| **Sem versão publicada** (rascunho; o TDN só mostra um aviso de erro) | **2.550** |

| Seção do TDN | Páginas | Onde está o resumo |
|---|---|---|
| Raiz (visão, fluxos, tabela de 516 parâmetros MV_) | 1 | `faturamento-tdn/01-nucleo.md` |
| Conceitos, Configurações, Ciclo de vida, LGPD, Numeração, Metas, Procedimentos, Vídeos | 88 | `01-nucleo.md` |
| Reforma Tributária | 8 | `02-reforma-expedicao.md` |
| Expedição Contínua (notas de release) | 3 (≈ 1.700 itens) | `02-reforma-expedicao.md` |
| Integrações e Rotinas Automáticas (ExecAuto) | 59 | `03-integracoes-execauto.md` |
| Menu do Módulo (283 rotinas; 76% sem conteúdo) | 3.065 | `04-menu-do-modulo.md` |
| Pontos de Entrada | 604 | `05-pontos-de-entrada.md` |
| FAQs | 316 | `06-faqs.md` |
| Dashboards, Smart View, Portal Gestão de Vendas, Acervo, Localizações | 434 | `07-dashboards-portal-acervo.md` |

**O que o TDN do Faturamento NÃO cobre** (buscar em outra fonte):
- NF-e/NFS-e: transmissão, TSS, monitor e modelos (SPEDNFE, SPEDNFSE, FISA022, FISA020) estão **sem conteúdo** [370613202, 370613247, 370615130, 312165816].
- TES (MATA080) traz só o índice. TES Inteligente (MATA089) está sem conteúdo [353279336, 353291892].
- Cálculo de CBS/IBS: fica no Configurador de Tributos (ver `configurador-tributos-reforma.md`). O Faturamento só traz os campos e as rotinas de apoio (§5).
- ExecAuto do MATA521 (exclusão de nota), do MATA010 (produto), do MATA030 (cliente) e da liberação de pedido.
- Localizações: 90 páginas, 13 países, **nenhuma do Brasil**.
- Contratos recorrentes de serviço: o menu aponta para o SIGAGCT (fora desta árvore).

---

## 1. Visão geral

**O que é.** O Faturamento transforma o pedido de venda em documento de saída. Na emissão, ele gera os títulos a receber, a comissão, os livros fiscais e a contabilização. Em serviços, o documento de saída é a NFS-e (RPS), com ISS e retenções.

**Por que importa para o cliente.**
> O faturamento é o ponto em que a receita nasce. Parâmetro errado aqui gera nota com imposto errado, título com valor errado ou nota que não se exclui dentro do prazo do município.

**Onde fica no Protheus.**

| Etapa | Rotina | Tabelas |
|---|---|---|
| Cadastros | Clientes (MATA030 / CRMA980), Produtos (MATA010), TES (MATA080), TES Inteligente (MATA089), Condição de pagamento (MATA360), Vendedores (MATA040), Tabela de preço (OMSA010), Natureza (financeiro) | SA1, AI0, SB1, SF4, SFM, SE4, SEC, SA3, DA0, DA1, SED |
| Regras comerciais | Regras de negócio (FATA100), Desconto (FATA080), Bonificação (FATA090), Alçada (MATA094) | ACS/ACT, ACO/ACP, ACQ/ACR, SCR |
| Pedido | Pedido de venda (MATA410) | SC5, SC6, AGG (rateio) |
| Liberação | MATA440 (pedido), MATA450/450A (crédito), MATA455 (estoque), MATA456 (crédito e estoque), FATA210 (regras) | SC9 |
| Documento de saída | MATA460A / MATA461 | SF2, SD2, SE1, SE3, SF3, SFT, CD2 |
| Exclusão | MATA521A / MATA521 | SF2, SD2, SF3, SE1 |
| Contabilização | On-line na emissão ou off-line (CTBANFS) | CT2 (LPs 610/620/630/635) |
| Reforma (apoio) | Nota de débito (MATA600), ND automática (FINA708), Ente governamental (pedido) | DKN, F7Q, F7T, AI0 |

```mermaid
flowchart LR
  CAD[Cadastros: cliente, serviço, TES, natureza, condição] --> PV[Pedido de venda MATA410]
  PV --> ALC{Alçada MV_PVAPROV?}
  ALC -- bloqueado --> APR[MATA094 aprova]
  APR --> REG
  ALC -- não usa / liberado --> REG{Regra de negócio / verba}
  REG -- bloqueio --> F210[FATA210]
  F210 --> CRD
  REG -- ok --> CRD{Crédito}
  CRD -- bloqueio 01/04/09 --> M450[MATA450 / 456]
  M450 --> NF
  CRD -- ok --> NF[Documento de saída MATA460A / 461]
  NF --> SE1[Títulos SE1 + retenções]
  NF --> FIS[Livros SF3/SFT]
  NF --> CTB[Contabilização LP 610/620]
  NF --> RPS[RPS → NFS-e via TSS]
  RPS -- erro / cancelamento --> EXC[MATA521: prazo do município]
```

Ordem de bloqueio do pedido [804802719]: **alçada → regra/verba → crédito → estoque → faturar**. Em serviço puro, o estoque não deve bloquear (TES sem estoque).

---

## 2. Pré-requisitos

- [ ] **Expedição contínua** com fontes e dicionário a partir de dez/2025 (data de entrega, ente governamental, nota de débito) e de julho/2026 (NT 2025.002 v1.40, ente governamental) [1016680574, 1013622224]. Campo `F2_DTCOMP` (data de competência, NT 1.40) na expedição de 23/11/2026.
- [ ] **UPDDISTR** dos pacotes acima (ver `procedimentos-20261128.md`).
- [ ] **Configurador de Tributos** com as regras de ISS, IRRF, CSLL e, para 2027, CBS/IBS aprovadas por filial (ver `configurador-tdn-p12-temas.md`).
- [ ] **TSS e NFS-e** configurados no módulo Fiscal (fora desta árvore).
- [ ] **Menu**: o MATA600 (nota de débito) e a rotina "Espécies x Séries" não vêm no menu padrão antes da 12.1.2610. Incluir à mão se forem usados [1013620273, 975771112].
- [ ] **appserver.ini**: `App_Environment` e `MultiProtocolPort=1` para Dashboards e Metas de Vendas [567767216, 856942788].
- [ ] **Smart View**: LIB Label de 18/09/2023 ou posterior e dicionário da última expedição [753633818]. Os relatórios matr/fatr foram descontinuados em 31/10/2024 [817634349].
- [ ] **Decisões da §3** registradas.

Conferência **só leitura** dos parâmetros do estudo (sufixo e filial como variáveis; rodar com `sqlcmd ... -v SUF=990 FIL=01`):

```sql
-- Faturamento: parâmetros que decidem o comportamento em serviços (só leitura)
SELECT X6_FIL, X6_VAR, X6_TIPO, X6_CONTEUD, X6_DESCRIC
FROM SX6$(SUF)
WHERE D_E_L_E_T_ = ' '
  AND X6_FIL IN ('  ', '$(FIL)')
  AND X6_VAR IN ('MV_TPNRNFS','MV_FATGCGC','MV_ESPECIE','MV_LOJARPS','MV_ALIQISS','MV_DESCISS','MV_TPABISS',
                 'MV_RTIPFIN','MV_RTIPESP','MV_EXCNFS','MV_TIPOPRZ','MV_VLDSBT','MV_CANCNFE','MV_CANNFSE',
                 'MV_NFS_JOB','MV_FATTRAV','MV_BLOQUEI','MV_CREDCLI','MV_AVALCRD','MV_PVAPROV','MV_TALCFAT',
                 'MV_1DUPNAT','MV_1DUPREF','MV_NFEQUEB','MV_RNDISS','MV_RNDIRF','MV_RNDCSL','MV_VLRETIR',
                 'MV_BLOQCRED','MV_BLQCRED','MV_TPRDSP','MV_TPRTDSP','MV_LDTENTR','MV_NDTES','MV_NDSERIE',
                 'MV_NDOPER','MV_NDCFOP','MV_MVCSA1','MV_CTBNFSE','MV_HORARMT')
ORDER BY X6_VAR, X6_FIL;
```

Parâmetro que não aparecer no resultado: ou não existe na release (ex.: `MV_LDTENTR`, anunciado para fev/2026), ou o TDN grafou errado (§8.4).

---

## 3. Decisões antes de começar

Cada linha muda o comportamento de todas as notas. **Quem decide:** fiscal e financeiro do cliente. A consultoria configura e explica o efeito.

| Decisão | Opção A | Opção B | Fonte |
|---|---|---|---|
| **Numeração da nota** `MV_TPNRNFS` | 1 = SX5 tabela 01 (padrão; trava mais em volume) | 3 = SD9 (volume alto; com `MV_FATGCGC = .T.` numera por CNPJ). 2 = License Server | [329024579, 142804418] |
| **Retenção nas parcelas** `MV_RTIPFIN` / `MV_RTIPESP` (posições ISS, IRRF, INSS, CSLL, Cofins, PIS) | Imposto retido todo na 1ª parcela | Rateado entre as parcelas | [367238705, 789976570] |
| **ISS retido pelo tomador** `MV_DESCISS` + `MV_TPABISS` | `MV_TPABISS = 1`: desconta o ISS do valor do título | `MV_TPABISS = 2`: gera título de abatimento | [faturamento-raiz] |
| **Quem recolhe o ISS** | `A1_RECISS = S` (cliente retém) | `A1_RECISS = N` (a empresa recolhe; natureza com "Calcula ISS"; gera título TX) | [336400295] |
| **Exclusão de NFS-e** `MV_EXCNFS` + `MV_TIPOPRZ` + `MV_VLDSBT` | Prazo em dias após a emissão (`MV_TIPOPRZ = 2`) | Até o dia X do mês seguinte (`MV_TIPOPRZ = 1`). `MV_EXCNFS = 0` impede | [306851799, 267797581] |
| **Cancelar antes de excluir** `MV_CANNFSE` / `MV_CANCNFE` | .T.: só exclui no ERP após o cancelamento autorizado (job FATJOBNFE por filial) | .F.: exclui direto (risco de nota viva na prefeitura) | [272154294] |
| **Alçada do pedido** `MV_PVAPROV` + `MV_TALCFAT` | Sem alçada | Alçada por valor (1) ou por desconto (2) — desde a 12.1.2410 | [804802719] |
| **Crédito** `MV_BLOQUEI`, `MV_CREDCLI`, `MV_AVALCRD` | Bloqueio de crédito ligado; reavalia a cada alteração | `MV_AVALCRD = .T.`: mantém a liberação se o valor não passar do último liberado | [225950030, 374309314] |
| **Uma nota por código de serviço** `MV_NFEQUEB` | .F.: uma nota com vários códigos | .T.: quebra por código de serviço | [faturamento-raiz] |
| **Estoque por job** `MV_NFS_JOB` | .F. (sem job FAXJOB) — **obrigatório se não houver job** | .T. só com o job FAXJOB ativo | [6784025] |
| **Trava de registros** `MV_FATTRAV` | Vazio (padrão) | 4 = todos (recomendado pela FAQ de numeração). Não usar com os PEs `MT410TRV`/`M461TRV` | [235312018, 329024579] |
| **Cliente em MVC** `MV_MVCSA1` | .T. = CRMA980 (MVC) | .F. = MATA030 (PEs `M030*` só aqui) | [520673220] |

---

## 4. Passo a passo – pedido de serviço até a nota

Cenário: serviço prestado no município do emitente, cliente PJ que retém ISS, IRRF e CSLL. Dados fictícios.

1. **Cadastre o serviço.** Menu: `Faturamento > Atualizações > Cadastros > Produtos` (MATA010).
   - `B1_CODISS`: código do serviço da lista municipal (alimenta `D2_CODISS` e o livro de ISS).
   - `B1_ALIQISS` (o TDN também chama de `B1_ISS`; conferir no SX3): vazio usa `MV_ALIQISS`.
   - Calcula INSS só se o serviço for de cessão de mão de obra.
2. **Cadastre ou revise a TES de serviço.** `Atualizações > Cadastros > Tipos de Entrada e Saída` (MATA080).
   - `F4_ESTOQUE = N` (senão o pedido cai em bloqueio de estoque 02) [366650137].
   - `F4_DUPLIC = S` (sem duplicata não há título nem comissão) [790653376].
   - `F4_ISS = S` e `F4_LFISS = S` (calcula e escritura o ISS) [244428448].
   - Em 2027, a TES deve apontar para as regras do Configurador; a validação automática de campos da SF4 pelo Configurador foi descontinuada em 12/12/2025 e 27/02/2026 [02-reforma §5]: **conferir na mão**.
3. **Revise o cliente.** `Atualizações > Cadastros > Clientes` (CRMA980 com `MV_MVCSA1 = .T.`).
   - `A1_RECISS = S` (cliente retém ISS), `A1_NATUREZ` (natureza que liga as retenções), Tipo (F, L, R, S, X), condição, vendedor.
   - Crédito: `A1_RISCO`, `A1_LC`, `A1_VENCLC`. O risco vale mais que a classe e o limite [336400297].
   - Ente público: `AI0_ENTGOV` (§5.2).
4. **Inclua o pedido.** `Atualizações > Pedidos > Pedidos de Venda` (MATA410).
   - Cabeçalho: tipo N, cliente, condição, natureza, **"Recolhe ISS?"** (vence o cadastro do cliente) e **"ISS incluso"** (Não = soma o ISS ao total) [244428448].
   - Item: serviço, quantidade, preço, `C6_OPER` (TES inteligente) ou `C6_TES`, código de serviço, `C6_ENTREG`.
   - Datas de entrega diferentes entre itens geram **notas separadas** [1016680574, 225264286].
5. **Confira a planilha financeira.** `Outras Ações > Planilha Financeira`: mostra impostos e parcelas antes de faturar. É o teste rápido do cálculo [272412132].
6. **Libere.** Se o pedido não ficar apto: crédito em MATA450/456, estoque em MATA455. A legenda amarela do MATA410 **não** mostra bloqueio de crédito nem de estoque [244940135]. Olhe a SC9 (`C9_BLCRED`, `C9_BLEST`).
7. **Gere o documento de saída.** `Atualizações > Faturamento > Documento de Saída` (MATA460A).
   - Série do RPS (`MV_LOJARPS`, padrão "RPS"). Perguntas: aglutinar pedidos, contabilização on-line.
   - O acesso 51 impede data retroativa **só no MATA460A**. Pelo "Prep. Doc. Saída" do MATA410, negar por privilégio ou usar o PE `M460MKB` [272705839].
8. **Transmita a NFS-e** pelo Fiscal (TSS). O número da NFS-e volta depois: grava em `F2_NFELETR` [271676309].
9. **Contabilize.** On-line (LP 610 item, 620 cabeçalho) ou off-line com CTBANFS após a transmissão, para levar o número da NFS-e ao histórico [271676309, 244940386].
10. **Teste:** pedido de 1 serviço, R$ 10.000,00, cliente que retém ISS e IRRF. Resultado esperado na §6.

## 5. Passo a passo – casos especiais

### 5.1 Exclusão e cancelamento de NFS-e
1. **Confirme o prazo do município** (lei local). O TDN traz uma tabela antiga, com erros nos códigos de Brasília e Aracaju [306851799]. Grave `MV_EXCNFS` e `MV_TIPOPRZ` **por filial**.
2. **Ligue o cancelamento assíncrono:** `MV_CANNFSE = .T.` e o job `FATJOBNFE` no appserver.ini, um por filial [272154294].
3. **Antes de excluir no MATA521:** cancele baixas do título (help `BAIXAPARC`) e exclua notas de complemento (`D2_NFORI`) [384589477, 266979207]. **Título de ISS baixado sempre impede a exclusão** [306851799].
4. ISS já vencido: o caminho é processo administrativo ou nota substituta (`MV_VLDSBT`) [267797581].
5. **Teste:** excluir uma NFS-e dentro do prazo, conferir SF2/SE1 apagados e o pedido de volta à carteira (PE `M521CART` decide por item [6784244]).

### 5.2 Ente governamental (compra governamental, IBS/CBS)
1. No cliente: `AI0_ENTGOV` = 1 União, 2 Estado, 3 DF, 4 Município, 5 Consórcio, 6 Comitê Gestor [1013622224].
2. No pedido: `C5_GOVOPER` (gravado em `F2_GOVOPER`): 1 fornecimento com pagamento posterior; 2 recebimento após fornecimento; 3 fornecimento com pagamento já feito; 4 recebimento com fornecimento posterior.
3. O redutor (`pRedutor`) vem do Configurador. O grupo `gTribCompraGov` é obrigatório nas duas notas.
4. Facilitador: `Pedido > Outras Ações > Relacionadas > Ente Governamental` cria o pedido espelho. ⚠️ O TDN diz que a origem 1 gera espelho 2 e a origem 4 gera espelho 3: **conferir no sistema antes de faturar**.
5. A página trata NF-e. **NFS-e de ente governamental não está descrita.** Cruzar com `compras-governamentais-ibs-cbs-2027.md`.

### 5.3 Nota de débito (NT 2025.002, `finNFe = 6`)
1. Rotina MATA600 (menu manual antes da 12.1.2610). Parâmetros `MV_NDTES`, `MV_NDSERIE`, `MV_NDOPER`, `MV_NDCFOP` [1013620273].
2. TES da ND: Gera Dupl = N, Atu.Estoque = N (exceto tipos 07 e 09), Poder Terc. = N.
3. **NFS-e não aceita os tipos 07 (perda em estoque) e 08 (desenquadramento do Simples).**
4. Tipo 04 (multa e juros) e tipo 06 (pagamento antecipado) podem nascer automáticos pelo FINA708, a partir da tabela F7T do Financeiro [1139417616].
5. Pagamento antecipado com RA: RA vinculado ao pedido; a compensação no MATA461 grava a DKN. Sem RA: `MATA460A > Outras Ações > Vínc. Nota Débito`, **antes** da transmissão [1139417527].
6. Cenários 800001, 800002, 810001, 811001, 811002 e 811003 **não transmitem em homologação**. Não dê como testados.
7. Contábil: LP 616/617 (inclusão) e 618/619 (exclusão).

### 5.4 Data prevista de entrega (dPrevEntrega)
- `C6_ENTREG` nasce com a data base; `C5_FECENT` replica para os itens; a nota grava `F2_DTENTR` [1016680574].
- Pergunte `MT460A28` sobrepõe as datas na geração (não persiste entre acessos).
- Não grava data com frete vazio, F, D ou S. Rejeições 1153 a 1157 (janela de 3 meses, finalidade, modalidade de frete).
- Em serviço puro com NFS-e, a página não traz regra específica: avaliar caso a caso.

### 5.5 Integração e automação
- **Adapter EAI:** Schedule do Configurador (Agent + `FWEAI`), `MV_EAIURL2`, `MV_EAIWS`, um adapter por rotina e mensagem; depois, carga inicial [652401102]. Campos customizados vão em AddFields com `MV_EAIFLDS` [928069091].
- **Adapter Order (pedido):** versão 4.003; `TypeOperation < 3` vira `C6_OPER`, senão `C6_TES`; `C5_ORIGEM = MSGEAI` [654280200].
- **Gestão de Receitas (assinaturas):** pedido ligado à assinatura por `GRRSetHRHInfo('SC5', C5_NUM, 'MATA410')` [833935460]. Útil para serviço recorrente por plano.
- **ExecAuto do pedido (MATA410):** `C6_OPER` obrigatório em todos os itens, mesmo vazio. A rotina grava item a item: um item travado deixa o pedido **parcial** [6784012].
- **ExecAuto da nota (`MaPvlNfs`):** um documento por chamada e **não valida** `C9_BLEST`/`C9_BLCRED` [578374528].
- Vários exemplos de ExecAuto do TDN não compilam (FATA050, FATA090, FATA180, FATA310, MATA360, MATA415, exclusão do MATA410). Use só como guia de estrutura. Esqueletos corrigidos em `faturamento-tdn/03-integracoes-execauto.md`.

---

## 6. Resultado esperado (exemplo numérico)

Dados fictícios. Alíquotas de exemplo; a real depende do município e do Configurador. **Validar em teste antes de usar como referência.**

Pedido: 1 serviço de R$ 10.000,00, condição 2 parcelas (30/60), cliente retém ISS 5% e IRRF 1,5%. `MV_DESCISS = T`.

| Item | Valor |
|---|---|
| Valor do serviço / da nota | 10.000,00 |
| ISS (5%) — retido pelo tomador | 500,00 |
| IRRF (1,5%) — acima do mínimo `MV_VLRETIR` | 150,00 |
| Total a receber | 9.350,00 |

| Configuração | Parcela 1 | Parcela 2 |
|---|---|---|
| `MV_TPABISS = 1` e retenção **na 1ª parcela** (`MV_RTIPFIN`/`MV_RTIPESP`) | 5.000,00 − 650,00 = **4.350,00** | **5.000,00** |
| `MV_TPABISS = 1` e retenção **rateada** | 5.000,00 − 325,00 = **4.675,00** | **4.675,00** |
| `MV_TPABISS = 2` (abatimento) | Título principal sem desconto + títulos de abatimento separados | idem |

Na baixa, o recebido deve bater com o líquido da parcela. Divergência aqui costuma ser `MV_RTIPFIN`/`MV_RTIPESP` diferente do combinado.

---

## 7. Evidências do teste

| ID | Cenário | Como evidenciar | Consulta (só leitura) | OK |
|---|---|---|---|---|
| FT01 | Pedido de serviço liberado | SC9 sem bloqueio | `SELECT C9_PEDIDO, C9_ITEM, C9_BLCRED, C9_BLEST FROM SC9$(SUF) WHERE C9_FILIAL='$(FIL)' AND C9_PEDIDO='<pedido>' AND D_E_L_E_T_=' '` | [ ] |
| FT02 | Nota com ISS e código de serviço | SD2 com `D2_CODISS`, `D2_VALISS` | `SELECT D2_DOC, D2_SERIE, D2_COD, D2_CODISS, D2_BASEISS, D2_ALIQISS, D2_VALISS, D2_TES FROM SD2$(SUF) WHERE D2_FILIAL='$(FIL)' AND D2_DOC='<nota>' AND D_E_L_E_T_=' '` | [ ] |
| FT03 | Títulos e retenções nas parcelas (§6) | SE1 principal e abatimentos | `SELECT E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_VALOR, E1_SALDO, E1_ISS, E1_IRRF, E1_VENCREA FROM SE1$(SUF) WHERE E1_FILIAL='$(FIL)' AND E1_NUM='<nota>' AND D_E_L_E_T_=' ' ORDER BY E1_PARCELA, E1_TIPO` | [ ] |
| FT04 | Número da NFS-e gravado | `F2_NFELETR` preenchido após a transmissão | `SELECT F2_DOC, F2_SERIE, F2_NFELETR, F2_EMISSAO, F2_VALBRUT FROM SF2$(SUF) WHERE F2_FILIAL='$(FIL)' AND F2_DOC='<nota>' AND D_E_L_E_T_=' '` | [ ] |
| FT05 | Contabilização | Lote com LP 610/620 | Diagnóstico `tools/diagnostico/o2c_servicos.sql` | [ ] |
| FT06 | Exclusão dentro do prazo | SF2/SE1 apagados; pedido volta à carteira | FT01 + FT04 de novo | [ ] |
| FT07 | Exclusão fora do prazo | Help de prazo do município | print | [ ] |
| FT08 | Ente governamental (2027) | `F2_GOVOPER`, grupo `gTribCompraGov` no XML | `SELECT F2_DOC, F2_GOVOPER, F2_DTENTR, F2_DTCOMP FROM SF2$(SUF) WHERE ...` | [ ] |

Os campos de SD2/SE1 acima são os usuais; conferir no `SX3990` antes de rodar.

---

## 8. Cuidados

### 8.1 Pedido e liberação
> ⚠️ **"Recolhe ISS?" no pedido vence o cliente** [244428448]. Um pedido copiado leva o valor antigo.

- Sem código de serviço no produto, a apuração do ISS fica errada.
- Alterar e salvar o pedido **estorna a liberação** e refaz a análise [330839110].
- A legenda do MATA410 não mostra bloqueio de crédito nem de estoque [244940135].
- Liberação manual passa por cima do limite e do estoque: restrinja por acesso [366649458].
- A análise de crédito ignora frete, seguro, despesas e indenização [366649441].
- Regra de negócio prevalece sobre a tabela de preço; regra de desconto com campo vazio vale para todos [357604904, 357603065].
- Alçada: aprova o pedido inteiro; depois de criada a SC9, o estorno sai do fluxo do faturamento [804802719].
- Condição com adiantamento sem RA vinculado **não fatura** [256317539].

### 8.2 Documento de saída, título e numeração
> ⚠️ **Erro CHKE1NOTA (chave duplicada na SE1):** SE1 compartilhada com SF2 exclusiva. Alinhe o compartilhamento ou diferencie `MV_1DUPREF` por filial [267791330].

- `MV_NFS_JOB` ligado sem job FAXJOB deixa a nota com "ZZ" na SC9 e **impede a exclusão** [6784025].
- Parâmetro de arredondamento (`MV_RND*`) ausente vale F (trunca) [312163974].
- Numeração: não mude o compartilhamento da SX5 nem `MV_TPNRNFS` em produção sem plano [224452632]. Com `MV_FATGCGC = .T.`, filiais com o mesmo CNPJ dividem a numeração.
- O **novo controle de numeração** (AZZ, `MV_NUMINVO`) exige a 12.1.2610. **Não vale para a 2510** [975771112].
- Comissão só nasce se houver duplicata; a parte da baixa só nasce na baixa.
- `MV_FATTRAV` não pode ser usado com os PEs `MT410TRV`/`M461TRV` (risco de deadlock).

### 8.3 Pontos de entrada (o que mais derruba implantação)
- **SF2460I** roda **dentro** da transação da nota: sem tela, sem chamada externa, sem demora [6784447].
- **M460FIM** roda **fora** da transação: lugar de integração; via `MaNfs2Nfs`, posicione SF2/SD2 à mão [6784180].
- **MT410TOK** dispara em inclusão, alteração, cópia e exclusão: teste `nOpc` [6784353].
- **M410PVNF** só cobre o faturamento chamado de dentro do pedido: repita a regra no **M460MARK** [6784152, 6784189].
- **M460FIL** exige **M460QRY** com a mesma regra em SQL [6784197].
- **M460ISS** só roda com `F4_ISS = S` e `F4_LFISS = S`; é cálculo legado. Prefira o Configurador [6784187].
- Não há, nesta árvore, PE de XML de NFS-e (o `PE01NFESEFAZ` é da NF-e) [286021342].
- PE também roda em ExecAuto e integração: teste `IsBlind()` e use `Help()` para o erro cair no log.
- PEs `M030*` são do MATA030; com CRMA980 (MVC) podem não disparar (inferência; validar).
- Top 30 com uso e cuidado: `faturamento-tdn/05-pontos-de-entrada.md` §2.

### 8.4 Fonte com erro ou desatualizada
- Grafias divergentes no TDN: `MV_TPRDSP` × `MV_TPRTDSP`; `MV_VEBLQRG` × `MV_VEBLORG`; `MV_BLOQCRED` × `MV_BLQCRED`; `MV_SELLOT` × `MV_SELLOTE`; `MV_ALTPREC` × `MV_ALTPRECF`; `MV_EAIURL`/`MV_EAIPORT` × `MV_EAIURL2`/`MV_EAIWS`. `MV_CFDNAF1`/`MV_CFDNAF2` parecem trocados.
- O prazo de exclusão de NFS-e por município é de uma tabela antiga.
- A página do pedido descreve `F4_ISS` de forma ambígua. `F4_ISS` manda calcular; quem recolhe sai de `A1_RECISS`, do pedido e da natureza.
- Muitas FAQs citam P11/MP11 e PIS/COFINS. Algumas sugerem alterar tabela direto (`E5_LA`, SC9): só como contorno, com backup, homologação e aprovação.
- O Dashboard Backoffice diverge no binário mínimo entre páginas (jan/2021 × out/2021) [567767216, 593254737].

### 8.5 Limites do módulo para serviços
- O Dashboard de Faturamento lê a SC9, só na moeda 1; não tem indicador de NFS-e, ISS, contrato ou receita recorrente [592056675].
- O Portal Gestão de Vendas só envia pedido tipo N, não tem TES por item, não calcula imposto off-line e na NFS-e só redireciona à prefeitura [649301318, 581866240].
- Contrato de parceria (FATA400) parece venda para entrega futura; **não** é o contrato recorrente de serviços (esse é o SIGAGCT) [364909108].

---

## 9. Checklist de liberação para produção

- [ ] Pré-requisitos da §2, com a consulta do `SX6` rodada e os nomes conferidos
- [ ] Decisões da §3 registradas e aprovadas pelo fiscal e pelo financeiro do cliente
- [ ] Prazo de exclusão de NFS-e confirmado na lei de cada município e gravado por filial
- [ ] `MV_NFS_JOB` coerente com a existência do job FAXJOB
- [ ] Testes FT01–FT08 da §7 com evidência (FT08 só para 2027 e ente público)
- [ ] Nenhuma configuração de PIS/COFINS com vigência a partir de 01/01/2027
- [ ] PEs do cliente revisados contra a §8.3 (transação, `IsBlind()`, M410PVNF × M460MARK)
- [ ] Acessos: 51 (data retroativa), 50 (edição do número), 192/193 (dados pessoais, LGPD)
- [ ] Volta atrás da §10 conhecida

## 10. Volta atrás

- **Parâmetro errado:** voltar o `X6_CONTEUD` anterior (guardar o valor antes da mudança). Não afeta notas já emitidas.
- **Nota emitida errada (NFS-e):** cancelar na prefeitura (job FATJOBNFE), excluir no MATA521 dentro do prazo, refazer a liberação e refaturar. Fora do prazo: nota substituta ou processo administrativo.
- **Nota excluída no ERP mas autorizada no fisco:** voltar a data base, refaturar com o mesmo número e acompanhar no monitor [364928856]. Prevenção: `MV_CANNFSE`/`MV_CANCNFE = .T.`.
- **Numeração:** nunca "corrigir" SD9/SX5 direto no banco. Reutilizar número só pelo fluxo do TDN (excluir e digitar o número; `MV_MUDANUM` com SD9) [225263579].
- **PE com problema:** tirar o fonte do RPO só com o ok do Robson (compilação e RPO exigem confirmação).

## 11. Papéis

| Atividade | Consultoria | Fiscal | Financeiro | TI |
|---|---|---|---|---|
| Decidir retenção nas parcelas, ISS e prazos de exclusão (§3) | C | A/R | R | — |
| Decidir numeração e compartilhamento (SX5, SF2, SE1) | R | C | C | A |
| Configurar parâmetros, TES, cliente, serviço | R | A | I | — |
| Jobs (FATJOBNFE, FAXJOB, Schedule EAI) e appserver.ini | C | I | I | A/R |
| PEs e ExecAuto | R (especificar) | C | C | A/R (desenvolver) |
| Testes FT01–FT08 | R | A | A | C |

## 12. Tabelas, campos e referências

| Tabela | Conteúdo | Campos usados neste estudo |
|---|---|---|
| SA1 / AI0 | Cliente / complemento | `A1_RECISS`, `A1_NATUREZ`, `A1_RISCO`, `A1_LC`, `A1_VENCLC`, `A1_CGC`; `AI0_ENTGOV` |
| SB1 | Produto / serviço | `B1_CODISS`, `B1_ALIQISS` (ou `B1_ISS`) |
| SF4 | TES | `F4_ESTOQUE`, `F4_DUPLIC`, `F4_ISS`, `F4_LFISS` |
| SE4 / SEC | Condição de pagamento | `E4_CTRADT` (adiantamento); mesmo compartilhamento nas duas |
| SC5 / SC6 | Pedido | `C5_FECENT`, `C5_GOVOPER`, `C5_CONAPRO`, `C5_TIPLIB`; `C6_OPER`, `C6_TES`, `C6_ENTREG`, `C6_QTDLIB` |
| SC9 | Liberações | `C9_BLCRED` (01, 04, 09; 10 = faturado), `C9_BLEST` (02), `C9_DATENT` |
| SF2 / SD2 | Documento de saída | `F2_NFELETR`, `F2_DTENTR`, `F2_DTCOMP`, `F2_GOVOPER`, `F2_CHVNFE`, `F2_FINND9`; `D2_CODISS`, `D2_NFORI` |
| SE1 / SE3 | Títulos / comissões | parcelas, abatimentos de ISS e IRRF |
| SD9 / AZZ | Numeração por SD9 / espécies × séries (2610) | `D9_STATUS`, `D9_KEYNF`; `AZZ_PASTDT` |
| DKN / F7Q / F7T | Documentos referenciados / adiantamento × ND / encargos e antecipações | `DKN_ORIGEM`, `DKN_CHVNFE` |

**Fontes** (lidas em 22/12/2026):
- TDN "Faturamento - Protheus 12" e toda a árvore (4.596 páginas). Cópia bruta fora do git: `C:\TOTVS\notas-tdn\faturamento-20261222\` (JSON, `secoes\*.md`, `indice.csv`).
- Resumos por seção (no git): `estudos/faturamento-tdn/01-nucleo.md` a `07-dashboards-portal-acervo.md`.
- Estudos internos: `o2c-servicos-blueprint.md`, `configurador-tributos-reforma.md`, `configurador-tdn-p12-temas.md`, `compras-governamentais-ibs-cbs-2027.md`.
- O Terminal de Informação não foi acessado.

## 13. Catálogos detalhados (estudos/faturamento-tdn)

| Arquivo | O que tem |
|---|---|
| `01-nucleo.md` | Visão, ciclo de vida, conceitos, configurações; **tabela dos 516 parâmetros MV_** com relevância para serviços (60 alta, 70 média, 47 ⚠️ pré-2027); numeração nova; LGPD |
| `02-reforma-expedicao.md` | Reforma no Faturamento (data de entrega, ente governamental, ND, DKN, FINA708); itens da Expedição Contínua por tema; checklist CBS/IBS |
| `03-integracoes-execauto.md` | Integrações (EAI, adapters, Gestão de Receitas, Importador XML, Intellector...) e 28 ExecAuto com esqueletos corrigidos |
| `04-menu-do-modulo.md` | 283 rotinas do menu com função e pageId; rotinas centrais de serviço em detalhe; tabelas mais citadas |
| `05-pontos-de-entrada.md` | 603 PEs por rotina; top 30 para serviços; armadilhas |
| `06-faqs.md` | 316 FAQs classificadas; 40 mais úteis (sintoma, causa, solução); padrões recorrentes |
| `07-dashboards-portal-acervo.md` | Dashboards, Smart View (FATSV001–039), Portal Gestão de Vendas, Acervo, Localizações |

## 14. Próximos passos sugeridos

1. Ligar o SQL Server local e rodar a consulta da §2 no `SX6990` para conferir os nomes divergentes (§8.4).
2. Reproduzir FT01–FT07 no ambiente local (grava dados: só com pedido do Robson).
3. Estudar NF-e/NFS-e e TES Inteligente no TDN do módulo **Fiscal**, já que o Faturamento não tem esse conteúdo.
4. Ligar este estudo ao `o2c-servicos-blueprint.md` (§4 checklist e §8 armadilhas).

## Histórico
| Versão | Data | O que mudou |
|---|---|---|
| 1.0 | 2026-12-22 | Criação: leitura integral da árvore do TDN (4.596 páginas) e síntese |
