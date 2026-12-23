# Resumo de estudo: Reforma Tributária e Expedição Contínua (SIGAFAT, P12)

Fonte: TDN, páginas baixadas em `C:\TOTVS\notas-tdn\faturamento-20261222\secoes\` (leitura em 22/12/2026).
Release de referência: 12.1.2510. Foco: consultor de implantação, Backoffice de serviços, reforma (CBS/IBS).

Convenção: os IDs entre colchetes são pageIds do TDN. Campos e parâmetros aparecem como estão no TDN.

**Regra fixa:** PIS/COFINS são extintos a partir de 01/01/2027 (CBS os substitui). Nas páginas lidas, PIS/COFINS aparecem só em itens de 2025 (sem contexto 2027+). Nenhum item de 2027+ cita PIS/COFINS, então não há alerta "⚠️ conferir" a marcar.

---

## 1. Reforma Tributária no Faturamento (cada página)

### 1.1 Página raiz [1013622209] "Reforma Tributária"

- Índice das subpáginas: data de entrega, ente governamental, eventos NF-e, notas de débito, FAQs e FAT0001/FAT0002.
- A página "Eventos NFE - Faturamento" [1013624241] não tem versão publicada no TDN. Não há conteúdo a resumir.

### 1.2 Data prevista de entrega (dPrevEntrega) [1016680574]

- **Pedido de venda (MATA410):**
  - `C6_ENTREG` (data por item). O inicializador usa `dDataBase`, então nasce com a data de acesso.
  - `C5_FECENT` (data no cabeçalho). Replica a data para os itens. Se os itens já existirem, pede confirmação e atualiza todos. Se o usuário recusar, o cabeçalho fica vazio.
  - Cada item com data diferente gera nota separada, porque a data entra na aglutinação.
- **Documento de saída (MATA460A e MATA410):**
  - `F2_DTENTR` é a data no cabeçalho da nota.
  - Não grava data para `C5_TPFRETE`/`F2_TPFRETE` em branco, `F` (FOB), `D` (por conta do destinatário) ou `S` (sem frete).
  - O pergunte `MT460A28` ("Data de Entrega ?", ordem 28) ignora as datas dos itens (`C9_DATENT`) e grava a data informada em `F2_DTENTR`. Os campos `C6_ENTREG` e `C9_DATENT` não mudam.
  - Sem pergunte preenchido, usa `C5_FECENT`. Se também estiver vazio, o sistema avisa e não gera a nota.
- **Parâmetro:** `MV_LDTENTR` (.T. habilita). A página diz que o parâmetro sai na expedição com previsão de fev/26. O pacote DSERFAT-33201 aparece em 26/01/2026 com o mesmo tema. Confirmar no ambiente.
- **Rejeições NT 2025.002 (grupo B):**
  - 1153: NFC-e (modelo 65) sem `dPrevEntrega`.
  - 1154: data mais de 3 meses após a saída (`dhSaiEnt`; se vazia, usa `dhEmi`).
  - 1155: data anterior à saída.
  - 1156: finalidade diferente de 1 (normal) e 4 (devolução).
  - 1157: modalidade de frete 1, 4 ou 9 com data informada.
- **Validação do pergunte:** a página sugere `X1_VALID` com `MV_PAR28 >= Date() .And. MV_PAR28 <= Date()+90`. Diz que é exemplo fora do padrão. O ponto de entrada `MT46DTEN` serve para regra própria.
- **Persistência:** o valor do pergunte não se mantém entre acessos. Isso protege o faturamento de datas antigas.
- **Evento 112150:** atualiza a data depois da transmissão. Fica no Monitor de Eventos do TAF.
- **Dependência:** dicionário atualizado. Fontes e dicionário saem na expedição de dez/2025.
- **Configurador e CST:** a página não cita Configurador, cClassTrib nem CST.

### 1.3 Ente Governamental (compra governamental) [1013622224]

- **Cadastro do cliente (SA1 / `AI0_ENTGOV`):** exige o cliente ser ente governamental para usar o tipo de operação no pedido. Valores: vazio (não é ente), `1` União, `2` Estado, `3` Distrito Federal, `4` Município, `5` Consórcio Público, `6` Comitê Gestor do IBS.
- **Tipo de operação (`C5_GOVOPER` / `F2_GOVOPER`):**
  - `1` Fornecimento com pagamento posterior. Destaca IBS como estimativa. Não é débito efetivo até o pagamento.
  - `2` Recebimento após fornecimento. Emitir nova NF com IBS e CBS pela alíquota da data do pagamento. Gera o débito na apuração assistida.
  - `3` Fornecimento com pagamento já realizado. Destaca IBS e CBS pela alíquota da data do pagamento.
  - `4` Recebimento com fornecimento posterior. O fato gerador é o recebimento.
- **Facilitador (Pedidos de Venda > Outras Ações > Relacionadas > Ente Governamental):** cria um pedido "espelho" da nota de origem. Preenche `C6_NFORI`, `C6_SERIORI` e `C6_ITEMORI`. A TES escolhida replica em todos os itens. A página diz que a origem `F2_GOVOPER = 1` gera o espelho com `2`, e a origem `= 4` gera o espelho com `3`. Ver armadilhas: o código gerado não bate com a origem, conferir no sistema.
- **Obrigatório:** o grupo `gTribCompraGov` nas duas notas (fornecimento e recebimento).
- **Cálculo:** no Configurador de Tributos (CFGTRIB), por fornecedor/cliente, produto/CFOP e tipo de operação. A alíquota reduzida é `pRedutor`, definida no Configurador.
- **Tags NF-e (gCompraGov):** `tpEnteGov` (AI0_ENTGOV), `pRedutor` (Configurador), `tpOperGov` (C5_GOVOPER / F2_GOVOPER).
- **Tabelas:** SA1, AI0, SC5, SF2.
- **Versões:** dicionário na expedição de dez/2025. Adequação à NT 2025.002 v1.40 na expedição de julho/2026.
- **LGPD:** acessos 192 e 193 (Relação de Acessos x Rotina) para dados sensíveis do ente. Log de auditoria disponível.
- **NFS-e:** a página não trata compra governamental em NFS-e.

### 1.4 Notas de Débito (NF-e finNFe = 6; NT 2025.002) [1013620273]

- **Conceito:**
  - Nota de Débito (`finNFe = 6`): acréscimo de IBS/CBS na ótica do emitente.
  - Nota de Crédito (`finNFe = 5`): redução. A página diz que só se gera pela rotina de Compras.
  - Não substituem complementar nem devolução de ICMS/IPI.
- **Rotina:** MATA600, com execução automática (ExecAuto). Entra no menu padrão só a partir da 12.1.2610. Em releases anteriores, incluir o menu manualmente.
- **Patches de fonte:** 12.1.2210, 12.1.2310, 12.1.2410 e 12.1.2510 (tratam os PEs legados). Patch separado para ND tipo 3 com mais de uma nota referenciada.
- **Legenda de cor:** depende de `MV_ESPECIE`, que liga série e espécie (ex.: NFS-e azul; NF-e amarelo; série sem espécie configurada fica cinza).
- **Parâmetros:**
  - `MV_NDTES`: TES padrão para ND automática.
  - `MV_NDSERIE`: série padrão (se vazio, usa a série da origem).
  - `MV_NDOPER`: tipo de operação (se vazio, usa o da origem).
  - `MV_NDCFOP`: CFOP (se vazio, usa o da origem).
  - Usados pelo FINA708 e pelo ExecAuto.
- **Tipos (campo "Tipo Compl.", `tpNFDebito`):**
  - `01` Transferência de créditos para cooperativas. Cliente = cooperativa. Vincula docs de entrada (até 300 na busca). Valor limitado ao saldo de crédito do emitente.
  - `02` Anulação de crédito por saídas imunes/isentas. Cliente = o próprio emitente. Grupo "Ajuste de Competência". Sistema sugere o valor ao fim do período.
  - `03` Débitos de notas não processadas na apuração. Cada linha = uma nota referenciada. O produto representa a nota inteira. Não informar quantidade.
  - `04` Multa e juros. Cliente = pagador. Cada item segue a proporção da nota original. Mesmo cClassTrib e alíquota efetiva do original. Gerada pelo FINA708 (ver 1.6).
  - `05` Transferência de crédito na sucessão. Cliente = empresa sucessora. Uma nota por sucessora.
  - `06` Pagamento antecipado. Cliente = adquirente. Quantidade do bem/serviço futuro. Referencia RA (ver 1.5 e 1.6).
  - `07` Perda em estoque. Fornecedor = próprio emitente. Vínculo opcional. Não se aplica a NFS-e. TES pode movimentar estoque.
  - `08` Desenquadramento do Simples Nacional. Vincula doc de saída. Não se aplica a NFS-e.
  - `09` Retorno por recusa parcial na entrega. Vincula um único doc de saída. Tela de itens com quantidade até o saldo recusável. TES obrigatória para todas as linhas. Só aparece com o campo `F2_FINND9` no dicionário (Ajuste SINIEF 34/2026).
  - Em todos: numeração e série geradas na confirmação, não editáveis.
- **Cenários não transmitíveis em homologação:** 800001 (fusão, cisão, incorporação), 800002 (transferência de crédito do associado), 810001 (crédito presumido ZFM), 811001, 811002 e 811003 (anulação, não processadas, desenquadramento SN). Dependem de `gTransfCred`, `gAjusteCompet` e da apuração assistida.
- **Validações:**
  - `NCNDDUPLIC`: TES não pode gerar duplicata (Gera Dupl = N).
  - `NCNDESTOQ`: TES não pode movimentar estoque (Atu.Estoque = N). Exceção: tipos 07 e 09.
  - `NOTPCOMPL`: NFS-e não aceita tipo 07 nem 08.
  - `NOTPODER3`: TES com controle de poder de terceiros (Poder Terc. = N).
  - `NOTVINC` e `NOTVINCITEM`: falta vincular documento ou item.
  - `A600DOCREF`: faltam dados para buscar o documento de referência.
- **Contabilização:**
  - LP 616 (débito, cabeçalho) e 617 (débito, itens).
  - LP 618 (exclusão, cabeçalho) e 619 (exclusão, itens).
  - Pergunte `MT600A`: Mostra Lanç.Contab, Aglut. Lançamentos, Lanç.Contab.On-Line.
- **Pontos de entrada:**
  - Rotina em MVC: valem os PEs MVC padrão.
  - `M600Tp4` e `M600Tp6`: alteram `D2_OPER`, `D2_TES` e `D2_CF` na geração pelo FINA708 (tipos 4 e 6).
- **Dicionário:**
  - Nova tabela `DKN` (documentos referenciados). Campos principais: `DKN_DOC`, `DKN_SERIE`, `DKN_CLIFOR`, `DKN_LOJA`, `DKN_DOCREF`, `DKN_SERREF`, `DKN_PARREF`, `DKN_LOJREF`, `DKN_ITNFRE`, `DKN_TPMOV`, `DKN_CHVNFE` (44), `DKN_ORIGEM` (10), `DKN_CODNFE` (50), `DKN_ITXML`. Índice único com `DKN_ORIGEM`.
  - Nova tabela `F7Q` (adiantamento x ND). Índice por `F7Q_IDF7Q`.

### 1.5 FAQs de ND: DKN com e sem RA [1139416561], [1139417527] (FAT0001)

- **Com RA (recebimento antecipado):**
  - O RA vai ao pedido (MATA410) com condição de pagamento que permite adiantamento.
  - A ND tipo 6 sai do FINA708 ou do MATA600 com vínculo ao RA. O vínculo ND x RA fica em `F7Q`.
  - Ao compensar o RA no faturamento (aba Adiantamentos do MATA461), grava `DKN` com a chave de cada ND.
  - Excluir o documento de saída apaga os registros de `DKN`.
- **Sem RA (venda para entrega futura):**
  - Emitir a ND tipo 6 no MATA600, sem vínculo de RA, e transmitir.
  - Com o documento de saída faturado e não transmitido: MATA460A > Outras Ações > Vínc. Nota Débito. Marcar as NDs. Desmarcar exclui o vínculo.
  - NDs com RA não aparecem nessa opção.
- **XML:** a referência vai no grupo `gPagAntecipado` (`refNFe`).
- **Pontos:**
  - Só ND com chave (autorizada) é referenciada. Referência inexistente gera rejeição 1147.
  - Não vincular nem desvincular ND de documento já transmitido.
  - `DKN_ORIGEM` = MATA461 nos dois cenários.

### 1.6 FAT0002: ND automática pelo FINA708 [1139417616]

- O FINA708 (Faturamento de Encargos e Antecipações) lê a tabela `F7T`, que o Financeiro grava.
  - Tipo 1 (multa/juros): baixa a receber (FINA070) de título originado por documento de saída, moeda 1. Gera ND tipo 4 com a soma de juros e multa.
  - Tipo 2 (antecipação): RA vinculado a pedido (MATA410) com condição que permite adiantamento. Gera ND tipo 6 com o valor do pedido.
- O RA precisa estar ligado a pedido, porque o Financeiro não tem produtos. Um RA pode ir a mais de um pedido, e um pedido aceita mais de um RA.
- Cada pagamento antecipado, total ou parcial, gera ND própria (LC 214/2025, art. 10, § 4º, citado na página).
- Pagamento sem RA não passa pelo FINA708. A ND tipo 6 é manual no MATA600.

---

## 2. Expedição Contínua: como a página está organizada

- A página "Pacotes de Atualização - Faturamento" [521997859] traz 3.444 linhas de itens. O mesmo conjunto de listas (MANUTENÇÃO, INOVAÇÃO e LEGISLAÇÃO) aparece quatro vezes no arquivo. Ao deduplicar, sobram **1.683 itens únicos**. Datas de 24/05/2023 a 04/12/2026.
- A página informa que correções acumuladas do Faturamento estão no pacote Backoffice, com corte em 07/12/2026.
- A seção de dicionário [568925032] tem pacotes por período. Os mais recentes são de 01/11/2026 a 11/12/2026 (ex.: pacote 017965, F2_DTCOMP). No arquivo, cada item aparece repetido. Dicionário com tema relevante: 41 itens únicos.
- Os itens são agrupados por tema (regra por palavras-chave no título; é uma triagem automática, confira antes de usar):

| Tema | Itens únicos |
|---|---|
| reforma | 67 |
| NFS-e / serviços | 19 |
| numeração | 26 |
| financeiro | 78 |
| outros (Brasil e todos os países, sem tema acima) | 1.408 |
| outros (escopo de país fora do Brasil: MÉX, ARG, COL, PER, PAR etc.) | 85 |

- Itens fora do tema "outros": a lista completa está nas seções 3.1 a 3.5. Os itens "outros" foram contados, não listados, como pediu o briefing.
- Observação: itens de Configurador de Tributos (CFGTRIB, FATSV005/012/015/025) entram no tema reforma. Parte desses itens não é de reforma (ex.: ISS, Suframa, ZFM). Revisar caso a caso.

---

## 3. Tabelas da Expedição Contínua (itens de reforma, serviços, NFS-e, numeração e financeiro)

Ordem: data decrescente. "Data/pacote" = data de publicação do item e categoria (manutenção, inovação ou legislação). A coluna "Rotina" vem do título; "—" quer dizer que o título não cita rotina. Para dicionário, a coluna traz período e código do pacote.

#### 3.1 Reforma tributária (Brasil/todos) (67 itens)

| Data/pacote | Rotina | O que mudou | Tema |
|---|---|---|---|
| 04/12/2026 (legislacao) | — | 21/07 - 19/09 inbounddocument / Recusa TOTAL Não permite utilizar TES que controla Poder de Terceiros | reforma |
| 01/12/2026 (legislacao) | — | Analise clp legislação nt 2025.002 ajuste de grupo de tags gcompet. | reforma |
| 23/11/2026 (legislacao) | — | Atualização NT 2025.002 v1.40 - Criação do campo Data de Competência F2_DTCOMP | reforma |
| 23/10/2026 (manutencao) | DKN | Chave da NF de débito não grava na DKN após vínculo | reforma |
| 23/10/2026 (manutencao) | CFGTRIB | - CFGTRIB - Operação Suframa Com Divergência No Cálculo Dos Impostos Ao Informar Desconto No Cabeçalho Do Pedido Campo C5_PDESCAB | reforma |
| 02/10/2026 (manutencao) | MATA600, MV_NFS_JOB | Nota de Debito (MATA600) - Inclusão de ND Tipo 07 - Perda Em Estoque com TES F4_ESTOQUE = 'S' e MV_NFS_JOB ativo | reforma |
| 30/09/2026 (legislacao) | MATA600 | Inclusão de nota de débito (MATA600) com a finalidade de perda em estoque | reforma |
| 10/09/2026 (manutencao) | FATSV025 | FATSV025 Exibindo Valor dos Impostos IBS E CBS Zerados | reforma |
| 08/09/2026 (manutencao) | — | Documento de Saída - Aglutina Pedidos Iguais com Nota de Débito de Recebimento antecipado | reforma |
| 18/08/2026 (legislacao) | — | CLIENTE ENTREGA PARA PEDIDOS GERADOS PELA MEDIÇÃO TAG INDDEST NOVA TRIBUTAÇÃO | reforma |
| 15/08/2026 (legislacao) | — | NOTA DE CRÉDITO DE REDUÇÃO DE VALORES ROTINAS ADICIONAIS | reforma |
| 08/08/2026 (legislacao) | — | GERAÇÃO AUTOMATICA DE ND PARA RECEBIMENTOS ANTECIPADOS | reforma |
| 07/08/2026 (manutencao) | FISXAPUR | - Adequação da rotina de apuração - FISXAPUR | reforma |
| 07/08/2026 (legislacao) | — | Nota de débito de juros/multa a partir da baixa | reforma |
| 07/08/2026 (legislacao) | — | Fornecedor do tributo ISS devido na nota de saída com conf. de tributos | reforma |
| 06/08/2026 (manutencao) | — | Nota de Débito (Tipo 6): Chave de Acesso de Nota de Serviço Referenciada Não Gravada, Causando Rejeição na Transmissão | reforma |
| 05/08/2026 (legislacao) | — | Reforma Tributária / Validar impactos da nova Nota de Débito do tipo Perda em Estoque | reforma |
| 29/07/2026 (manutencao) | — | Informando o código do cliente ao invés do fornecedor na Nota de Débito com Tipo de Complemento 7 = Perda de Estoque | reforma |
| 24/07/2026 (inovacao) | MATA103 | DMANMAT02-57441 MATA103 / NC Redução de Valores / Descida Fontes Compras e Integrações EST e ATF | reforma |
| 21/07/2026 (inovacao) | — | Atualização NT2025.002 v1.40 - Ente Governamental | reforma |
| 16/07/2026 (manutencao) | — | Ente Governamental | reforma |
| 16/07/2026 (legislacao) | — | Nota de Débito - Nota Fiscal de Serviço | reforma |
| 22/06/2026 (inovacao) | — | Nota de Débito - Ajustes internos em chamadas de rotinas do Backoffice - Financeiro | reforma |
| 10/06/2026 (inovacao) | — | Nota de Débito - Ajustes internos em chamadas de rotinas do Backoffice | reforma |
| 08/05/2026 (manutencao) | — | Nota Fiscal de Débito de perda em estoque | reforma |
| 27/04/2026 (inovacao) | — | - Geração de Nota de Débito de Multa de Juros automática | reforma |
| 27/02/2026 (legislacao) | SF4 | Validação Configurador de tributos - Descontinuidade de validação dos campos SF4 (TES) parte 2 | reforma |
| 23/02/2026 (manutencao) | FATSV005 | Smart View - Atualização do objeto de negócio Configurador de Tributos - FATSV005 | reforma |
| 19/02/2026 (legislacao) | — | Pedido com Adiantamento X Nota de Débito de pagamento antecipado | reforma |
| 04/02/2026 (manutencao) | — | Venda Entrega + Cancelamento de nota simples faturamento na rotina exclusão de documento de saída | reforma |
| 26/01/2026 (legislacao) | MV_lDTENTR | MV_lDTENTR Habilitar o tratamento data de entrega prev. na NF. | reforma |
| 13/01/2026 (manutencao) | PE MT46DTEN | PE MT46DTEN Definir data de entrega nos Documentos de Saída | reforma |
| 12/01/2026 (legislacao) | MATI461 | Ajustes Reforma Tributária - Concatenação E2_TITPAI - MATI461 | reforma |
| 06/01/2026 (legislacao) | — | PILOTO-RTC -Nota de Débito de pagamento antecipado | reforma |
| 30/12/2025 (inovacao) | FATSV025 | Smart View - Atualização do objeto de negócio para considerar valores de impostos IBS e CBS - FATSV025 | reforma |
| 22/12/2025 (legislacao) | — | Notas fiscais não processadas da apuração | reforma |
| 16/12/2025 (manutencao) | — | - Ajuste API Sales Taxes - Tributos Genéricos | reforma |
| 15/12/2025 (legislacao) | FATSV012 | Smart View - Atualização do objeto de negócio para processamento de Impostos via configurador de tributos - FATSV012 | reforma |
| 12/12/2025 (legislacao) | FATSV005 | Smart View - Atualização do objeto de negócio para processamento de Impostos via configurador de tributos - FATSV005 | reforma |
| 12/12/2025 (legislacao) | SF4 | Validação Configurador de tributos - Descontinuidade de validação dos campos SF4 (TES) | reforma |
| 11/12/2025 (legislacao) | — | Notas de Débito - Ajustes - Reforma Tributária | reforma |
| 11/12/2025 (legislacao) | FATSV025 | Smart View - Atualização do objeto de negócio para processamento de Impostos via configurador de tributos - FATSV025 | reforma |
| 04/12/2025 (legislacao) | — | Tratamento Data Entrega no Faturamento via Pedido - Reforma Tributaria | reforma |
| 03/12/2025 (legislacao) | — | ND/NC Ajustes - Reforma Tributaria | reforma |
| 14/11/2025 (manutencao) | — | - Tratamento para Dedução de Comissão sobre a Base de Pis, Cofins e IPI e implementação do uso de preço sugerido como base de ICMS ST | reforma |
| 30/10/2025 (legislacao) | FATSV015 | Smart View - Atualização do objeto de negócio para processamento de Impostos via configurador de tributos - FATSV015 | reforma |
| 08/09/2025 (manutencao) | FATSV012 | Smart View - Pré-Nota (FATSV012) Correção do cálculo de IPI com Configurador de Tributos | reforma |
| 30/08/2025 (inovacao) | — | Ajutes Reforma Tributária - Concatenação E1_TITPAI | reforma |
| 22/07/2025 (legislacao) | — | Baixas a pagar - Gravação dos tributos na tabela FK7 | reforma |
| 04/07/2025 (inovacao) | — | Ajutes Reforma - Concatenação E5_DOCUMEN | reforma |
| 18/06/2025 (manutencao) | — | Configurador de tributos x Pré-nota - Smart View | reforma |
| 30/04/2025 (legislacao) | MATA461 | MATA461 - Conf. Tributos c/ rateio entre as parcelas | reforma |
| 24/04/2025 (inovacao) | — | Operandos de integração no configurador de tributos | reforma |
| 06/03/2025 (legislacao) | — | Nota de Crédito con cálculo de ICA por ítem COL | reforma |
| 06/02/2025 (manutencao) | — | Documento de Saída - Geração de título PIS, COFINS e CSLL com Configurador de Tributos | reforma |
| 22/01/2025 (manutencao) | — | Documento de Saída - Não considera o valor da Alíquota de ISS do configurador de tributos | reforma |
| 20/01/2025 (manutencao) | — | Error descuentos al generar una nota de crédito a partir de una factura ARG | reforma |
| 17/06/2024 (manutencao) | — | - Configurador de tributos - Operação zona franca de Manaus utilizando ID de Tributos específicos para ZFM | reforma |
| 14/06/2024 (inovacao) | TMKA150, FATA600 | Call Center/Faturamento - Ajuste do Configurador de Tributos (TMKA150 - FATA600) | reforma |
| 08/04/2024 (inovacao) | — | Pedidos de Venda - Fluxo de Caixa - Ajuste do Configurador de Tributos | reforma |
| 15/03/2024 (inovacao) | MAFISINI | Documento de Saída - Ajustes para o Configurador de Tributos MAFISINI | reforma |
| 04/01/2024 (manutencao) | — | Compensación de Nota de Crédito Automática CHI | reforma |
| 22/09/2023 (manutencao) | — | Nota de crédito actualiza el costo con el valor del IVA PAR | reforma |
| 22/08/2023 (manutencao) | MATA466N | Na inclusão de nota de crédito ao fornecedor na rotina MATA466N o saldo não é atualizado na tabela D14 | reforma |
| 28/06/2023 (manutencao) | — | Processar Apuração da EFD Contribuições - Erro no parâmetro FWTableStruct | reforma |
| 21/06/2023 (manutencao) | — | Configurador - Problema ao gravar schema de Prospect - Portal Gestão de Vendas | reforma |
| 19/06/2023 (manutencao) | — | Configurador Off-line do cadastro de Prospects - Portal Gestão de Vendas | reforma |

#### 3.2 Serviços e NFS-e (19 itens)

| Data/pacote | Rotina | O que mudou | Tema |
|---|---|---|---|
| 25/11/2026 (legislacao) | — | Desconto condicional e incondicional na Nfse | NFS-e/servicos |
| 30/10/2026 (inovacao) | — | Gravação Indevida de ISS no Contas a Receber (E1_ISS) em NFS sem Retenção na Fonte | NFS-e/servicos |
| 21/10/2026 (manutencao) | FATSV025 | FATSV025 Arquivo TRP não Encontrado no Modelo Visão de Dados Mercado Internacional | NFS-e/servicos |
| 17/03/2026 (manutencao) | — | Geração de pagamento de comissão calculando errado o ISS quando possui Multiplos vinculos | NFS-e/servicos |
| 29/12/2025 (inovacao) | MATA560 | MATA560 / Disponibilização do cálculo de consumo de vendas como serviço | NFS-e/servicos |
| 23/09/2025 (manutencao) | — | Calculo de frete (TMSA200) - Calculo não considera configuração da natureza no serviço (DC5) | NFS-e/servicos |
| 03/09/2025 (manutencao) | MANFS2NFS | MANFS2NFS - Rateio de frete nos itens | NFS-e/servicos |
| 23/05/2025 (inovacao) | — | DMS MEXICO Localização do processo de Sugestão de Compra vinculada ao orçamento/ordem de serviço | NFS-e/servicos |
| 06/05/2025 (manutencao) | — | Efetivação de Orçamento de Venda - Código do ISS do BZ_CODISS | NFS-e/servicos |
| 11/04/2025 (manutencao) | MANFS2NFS | Função MANFS2NFS não considera frete na base de cálculo do IPI e ICMS | NFS-e/servicos |
| 19/02/2025 (manutencao) | — | Proposta Comercial - Orçamento de Serviços - Total dos Itens de Produto | NFS-e/servicos |
| 23/05/2024 (manutencao) | MANFS2NFS, MV_1DUPNAT | Documento de Saída - MANFS2NFS - MV_1DUPNAT com função de usuário | NFS-e/servicos |
| 03/04/2024 (manutencao) | — | Documento de Saída - Execauto MaNfs2Nfs não gera títulos PCC e IR | NFS-e/servicos |
| 24/01/2024 (manutencao) | — | Relatório de Pré-Nota - Valores incorretos de ISS | NFS-e/servicos |
| 12/01/2024 (manutencao) | — | ISS - Nota com ISS no preço, após aplicar desconto, sistema mantém a base do ISS com valor do imposto calculado antes do desconto. | NFS-e/servicos |
| 09/11/2023 (manutencao) | — | Proposta Comercial - Orçamento de Serviços com Precificação | NFS-e/servicos |
| 27/10/2023 (manutencao) | — | Proposta Comercial Valor total não confere com o valor total do Orçamento de Serviços | NFS-e/servicos |
| 14/09/2023 (manutencao) | — | Campos de Serviço e Endereço não são preenchidos ao associar um documento ao Remito de Devolução | NFS-e/servicos |
| 01/06/2023 (inovacao) | — | Débitos Técnicos Mercado Internacional ARG | NFS-e/servicos |

#### 3.3 Numeração (26 itens)

| Data/pacote | Rotina | O que mudou | Tema |
|---|---|---|---|
| 06/08/2026 (manutencao) | — | Controle de Numerações de Notas | numeracao |
| 14/07/2026 (inovacao) | — | Adequação da obtenção de numeração fiscal na geração de lote de cobrança com Novo Controle de Numeração | numeracao |
| 07/07/2026 (manutencao) | — | Pedidos de Venda - Ajuste na Validação para Campos de Número do Documento e Série | numeracao |
| 27/05/2026 (manutencao) | MV_NUMINVO | Validação do MV_NUMINVO e correção de não conformidade na alteração do cadastro de série | numeracao |
| 28/10/2025 (manutencao) | PE M468NPEARR, MATA468N | PE M468NPEARR Manipulación de serie en generación de Notas (MATA468N) | numeracao |
| 15/10/2025 (manutencao) | — | Numeração de NF na Geração de Documento de Saída por Carga | numeracao |
| 26/08/2025 (inovacao) | — | Criação de novo controle numeração de nota fiscal | numeracao |
| 16/04/2025 (manutencao) | — | help EXISTNF - Numero de la factura ya archivado, no permite continuar con la captura de la NCC PER | numeracao |
| 11/03/2025 (manutencao) | — | Portal de Vendas - Meus Prospects não está sugerindo numeração automática | numeracao |
| 28/01/2025 (manutencao) | — | Obligatoriedad serie (F1_SERIE) en nuevos documentos de entrada MEX | numeracao |
| 10/01/2025 (manutencao) | SD9, A461NUMNF | Documento de Saída - Criação de Numeração SD9 com campo de usuário - Help: A461NUMNF | numeracao |
| 08/01/2025 (manutencao) | — | No se registra la serie 2 en los documentos al informar la serie COL | numeracao |
| 27/11/2024 (manutencao) | — | Controle de Numeração de Notas - Performance | numeracao |
| 31/10/2024 (manutencao) | — | Modificación de Serie previamente seleccionada en documentos COL | numeracao |
| 30/09/2024 (manutencao) | — | Documento de Saída - Ajuste de performance para numeração SX5 | numeracao |
| 11/09/2024 (manutencao) | — | Anulación de cheques, error en la serie NDC ARG | numeracao |
| 14/08/2024 (manutencao) | SD9, A461NUMNF | Documento de Saída - Criação de Numeração SD9 - Help: A461NUMNF | numeracao |
| 22/07/2024 (manutencao) | SD9, A461NUMNF | Geração de numeração SD9 - A461NUMNF | numeracao |
| 01/03/2024 (manutencao) | — | No informa el numero documento cuando existe un inicializador del campo F2_DO ARG | numeracao |
| 27/12/2023 (manutencao) | — | Relatório de Comissões - Geração de documento com a mesma numeração e clientes diferentes | numeracao |
| 16/11/2023 (manutencao) | — | Generación de Notas Fiscales a partir de Remitos numeración incorrecta ARG | numeracao |
| 27/09/2023 (manutencao) | MV_DIVERPV | Estorna item com número série ao apontar divergência MV_DIVERPV | numeracao |
| 01/09/2023 (manutencao) | — | Validación serie y número de documento de control de formulario PAR | numeracao |
| 29/08/2023 (manutencao) | — | Validación de serie y número de documento generación de factura desde pedidos PAR | numeracao |
| 28/08/2023 (manutencao) | — | Validación de serie y número de documento generación de remito desde pedidos PAR | numeracao |
| 23/08/2023 (manutencao) | — | Validación de serie y número de documento en control de formulario PAR | numeracao |

#### 3.4 Financeiro (78 itens)

| Data/pacote | Rotina | O que mudou | Tema |
|---|---|---|---|
| 06/11/2026 (inovacao) | MATS360 | Swagger Documentação API MATS360 Condição Pagamento | financeiro |
| 14/09/2026 (manutencao) | — | Pedidos de Venda Relacionado a RA Com Bloqueio de Crédito Devido a Falta de Arredondamento | financeiro |
| 11/09/2026 (manutencao) | — | Ajustes na geração automática de Notas de Débito de Multa e Juros e de Pagamento Antecipado | financeiro |
| 08/08/2026 (manutencao) | — | Erro “Cannot insert duplicate key” ao realizar baixa de parcela. | financeiro |
| 08/08/2026 (legislacao) | — | Vínculo de Notas de Débito sem RA com Documento de Saída | financeiro |
| 05/08/2026 (manutencao) | — | Pacote de correções de Alteração e baixa de títulos, e geração de títulos a pagar de comissão | financeiro |
| 14/07/2026 (manutencao) | FATSV019 | FATSV019 - Smart View Relação de Comissões não Retornando Dados | financeiro |
| 06/07/2026 (manutencao) | — | Pedido de venda (VTEX) - Cliente do pedido difere do cliente do título | financeiro |
| 03/07/2026 (manutencao) | — | API SalesCharge - Ajustes no tamanho dos campos de prefixo e número do título | financeiro |
| 19/06/2026 (inovacao) | — | Automatização do Envio de Evento 112140 - Resíduo no Pedido de Venda com RA Vinculado | financeiro |
| 19/05/2026 (inovacao) | — | Automatização do Envio de Evento 112140 - Eliminação de Resíduo - Pedido de Venda com RA | financeiro |
| 23/03/2026 (inovacao) | — | Mais Negócios – Consumo dos Dados do Título de Origem por meio de Campos Estruturados | financeiro |
| 12/01/2026 (legislacao) | — | Lote de Cobrança com Nota Fiscal e NCC Ativas | financeiro |
| 29/12/2025 (manutencao) | — | EAI Pedido de Venda VTEX (JSON) - Recebimento com reserva | financeiro |
| 11/12/2025 (manutencao) | MATA103, FINA040 | MATA103 Ao gerar uma NCC pelo pelo não grava a FK7 e por esse motivo ao tentar alterar o registro FINA040 o sistema trava | financeiro |
| 18/11/2025 (legislacao) | FISA170 | 28.10 - FISA170 - TX do IRRF para comissão com regra financeira na emissão não gera, somente quando é na baixa | financeiro |
| 31/10/2025 (inovacao) | — | Débito Técnico Múltiples Modalidades por Título (SEV), Índice número 6 utilizando los campos Sucursal, Título, Prefijo, Cliente/Proveedor y Tienda MI | financeiro |
| 23/10/2025 (legislacao) | — | Gravar o Banco de conhecimento via FK7 | financeiro |
| 14/10/2025 (manutencao) | — | Documento de Saída - Compensação de RA com condição de adiantamento e aglutinação | financeiro |
| 11/10/2025 (manutencao) | — | Actualización de la fecha de emisión de la factura en el título financiero | financeiro |
| 27/06/2025 (legislacao) | — | Desoneração da Folha de Pagamento (Faturamento) - Importações Indiretas | financeiro |
| 12/06/2025 (manutencao) | — | Medição com Condição de Pagamento Tipo 9 e Valor de Bonificação Manual não permitia a medição ser encerrada | financeiro |
| 09/06/2025 (manutencao) | — | Implementada localização Rússia (amarração pedido com adiantamento) | financeiro |
| 09/06/2025 (manutencao) | — | Relação de Atendimento de Telecobrança - fat.treports.fatxtrep gerando error.log quando o parâmetro está vazio | financeiro |
| 23/05/2025 (inovacao) | — | Portal de Vendas - Implementação do menu Minhas Comissões e Controle de Privilégios | financeiro |
| 15/05/2025 (manutencao) | — | Integração Protheus x Vtex - Gravação incorreta de percentual da forma de pagamento | financeiro |
| 14/05/2025 (manutencao) | — | Alteração do tipo da Condição de Pagamento após gravação | financeiro |
| 14/04/2025 (legislacao) | — | Exclusão dos registros da tabela FK7 - Impostos da baixa | financeiro |
| 31/03/2025 (legislacao) | — | Exclusão dos registros da tabela FK7 - Impostos da emissão | financeiro |
| 21/02/2025 (manutencao) | — | Exclusão de Documento de Saída - Não valida títulos de abatimento atrelados ao Documeto | financeiro |
| 08/01/2025 (manutencao) | — | Orçamento de Venda - Melhora de performance ao gerar planilha financeira | financeiro |
| 27/12/2024 (manutencao) | PE VLCEREQU | PE VLCEREQU Validar retenciones del documento EQU | financeiro |
| 31/10/2024 (manutencao) | MV_IMPBAIX | A rotina de baixa a pagar manual não considera o parâmetro MV_IMPBAIX | financeiro |
| 10/10/2024 (manutencao) | — | Condição de Pagamento tipo 9 na Proposta Comercial | financeiro |
| 09/10/2024 (manutencao) | — | Proposta Comercial - Planilha Financeira | financeiro |
| 20/09/2024 (manutencao) | MT461VCT | Documento de Saída - Compensação RA com ponto entrada MT461VCT | financeiro |
| 19/09/2024 (manutencao) | FINA330 | - FINA330 Estorno de compensação não retorna corretamente o saldo | financeiro |
| 13/09/2024 (manutencao) | — | Incidente rotina Antecipação Recebíveis | financeiro |
| 30/08/2024 (manutencao) | FINR400, FINR470 | Correções na baixa a pagar de valor maior e gravação de sequência de baixa e relatórios FINR400 e FINR470 | financeiro |
| 22/08/2024 (manutencao) | MV_CMP330 | Preparação de Documento de Saída - Compensação do RA com ICMS ST - MV_CMP330 | financeiro |
| 08/08/2024 (manutencao) | — | Condição de Pagamento - EAI PAYMENTCONDITION XML | financeiro |
| 26/07/2024 (manutencao) | — | Planilha Financeira (Orçamento) não calcula ICMS para prospect de outro estado - Portal Gestão de Vendas | financeiro |
| 27/06/2024 (manutencao) | MV_CMP330 | Preparação de Documento de Saída - Compensação do Recebimento Antecipado RA - MV_CMP330 | financeiro |
| 31/05/2024 (inovacao) | — | Pedidos de Venda - Melhoria na validação de RA | financeiro |
| 28/05/2024 (manutencao) | — | Cadastro de condição de pagamento com Antecipação | financeiro |
| 17/05/2024 (inovacao) | — | DMS ARGENTINA alteração no processo de validação de fatura para forma de pagamento negociada na rotina Atendimento de Modelo 2 (VEIXA018) | financeiro |
| 13/05/2024 (inovacao) | — | Implantação das taxas da Antecipação de Pagamento - Prazo Médio | financeiro |
| 09/05/2024 (inovacao) | — | Smart View - Estatística de Venda por Prazo de Pagamento - Ajustes no Objeto de Negócio e Atualização de Casos de Teste | financeiro |
| 09/05/2024 (inovacao) | — | FAT / Smart View / Listagem da Condição de Pagamento | financeiro |
| 24/04/2024 (inovacao) | — | Smart View - Relação de Comissões - Ajustes no Objeto de Negócio e Atualização de Casos de Teste | financeiro |
| 02/04/2024 (manutencao) | — | Causa raiz: Baixa de título não desconta icms na base de cálculo da Comissão de Vendas | financeiro |
| 28/03/2024 (manutencao) | — | Documento de Saída - Condição de Pagamento do tipo B - EC_RATEIO | financeiro |
| 20/02/2024 (inovacao) | — | Antecipação MN - Criar função para recebimento e tratamento do JSON | financeiro |
| 19/02/2024 (manutencao) | — | Erro Base Comissão Título Transferido | financeiro |
| 31/01/2024 (inovacao) | — | Implementar nova API no Wizard para receber Movimentos Negativos | financeiro |
| 23/01/2024 (manutencao) | FINA998 | Estandarizar compensación automática FINA998 PAR | financeiro |
| 12/01/2024 (manutencao) | — | Pedido de venda gerado pelo GCT não valida condição de pagamento tipo 9 | financeiro |
| 09/01/2024 (inovacao) | — | Débitos Técnicos - Ajuste de MenuDef - Manutenção de Comissões | financeiro |
| 27/12/2023 (manutencao) | — | Pedidos de venda x RA | financeiro |
| 08/12/2023 (inovacao) | — | Smart View - Cronograma Financeiro- Nova Implementação para Smart View | financeiro |
| 21/11/2023 (manutencao) | — | TITLESFIN - inconsistencia en los valores financieros ARG | financeiro |
| 16/11/2023 (inovacao) | — | Smart View - Relação de Comissões - Personalização de campos e a utilização da Classe FwExecStatement. | financeiro |
| 27/10/2023 (inovacao) | — | Smart View - Estatística de Venda por Prazo de Pagamento - Necessidade de adaptação da rotina para utilização da Classe FwExecStatement. | financeiro |
| 06/10/2023 (manutencao) | — | Títulos de pagamento de comissão não são levados para o REINF | financeiro |
| 06/10/2023 (legislacao) | — | Data de emissão do título de impostos PCC | financeiro |
| 29/09/2023 (inovacao) | MATR540 | Melhoria: Relatório de comissão de vendas (MATR540) para utilização do produto mais negócios. | financeiro |
| 15/09/2023 (manutencao) | — | Ao gerar um processo via rotina Baixa dos Orçamentos os campos C6_SERVIC e C6_ENDPAD não são preenchidos | financeiro |
| 06/09/2023 (manutencao) | — | Ao faturar o Pedido de Venda com RA e mais de 1 parcela, o valor do ICMS ST não é considerado na compensação automática | financeiro |
| 23/08/2023 (manutencao) | — | Exclusão de Documento de Saída com RA vinculado | financeiro |
| 18/08/2023 (manutencao) | — | Nota Fiscal x Contas a Receber com pedido de venda em outra moeda não esta aplicando indenização. | financeiro |
| 08/08/2023 (manutencao) | — | Pedidos de Venda - Condição de Pagamento inexistente via rotina automática | financeiro |
| 03/08/2023 (inovacao) | — | P.E para filtrar motivos de baixa a serem apresentados. | financeiro |
| 01/08/2023 (manutencao) | — | Exclusão de Documento de Saída com Pedido de venda Vinculado ao RA | financeiro |
| 11/07/2023 (manutencao) | — | Pedidos de Venda - Planilha Financeira com cálculo de IVA ajustado | financeiro |
| 03/07/2023 (manutencao) | — | Ordem motivo de baixa - Proteção do novo campo | financeiro |
| 30/06/2023 (manutencao) | — | Exclusão de Documento de Saída com Compensação (RA) | financeiro |
| 30/06/2023 (manutencao) | — | Ordem motivo de baixa. | financeiro |
| 05/06/2023 (manutencao) | — | Erro ao tentar receber a clientposition durante a gravação da AR7 | financeiro |

#### 3.5 Dicionário (pacotes de dicionário com tema reforma/serviços/numeração/financeiro, sem repetição: 41 itens)

| Período / código do pacote | Rotina | O que mudou | Tema |
|---|---|---|---|
| 01/11/2026 a 11/12/2026 / 018142 (legislação) | — | Inclusão de valid fiscal nos campos de valor liquido | reforma |
| 01/11/2026 a 11/12/2026 / 018122 (inovação) | — | Ajuste na consulta padrão do campo F2_MUNPRES | reforma |
| 01/11/2026 a 11/12/2026 / 018103 (inovação) | — | Consulta padrão do campo F2_MUNPRES | reforma |
| 01/11/2026 a 11/12/2026 / 018077 (manutenção) | — | Limitação dos Campos C5_PSOL e C5_PBRUTO em relação ao leiaute da NFe | reforma |
| 01/11/2026 a 11/12/2026 / 018076 (inovação) | — | Adicionar em Expedição Continua o campo C9_BLAGRO. | financeiro |
| 01/11/2026 a 11/12/2026 / 018072 (inovação) | — | Ente governamental help C5_GOVOPER - Saída não onerosa para ente governamental rejeição 1034 | reforma |
| 01/11/2026 a 11/12/2026 / 018069 (legislação) | — | Nota técnica 2026.005 simples nacional. | reforma |
| 01/11/2026 a 11/12/2026 / 018065 (legislação) | — | Implementação adequação do faturamento à nt 2026.008 v1.00 valor líquido do produto. | reforma |
| 01/11/2026 a 11/12/2026 / 018038 (inovação) | — | Ajustes de dicionário para atender ao Ajuste SINIEF nº 34/2026 | reforma |
| 01/11/2026 a 11/12/2026 / 017965 (legislação) | — | Atualização NT 2025.002 v1.40 - Criação do campo Data de Competência F2_DTCOMP | reforma |
| 01/11/2026 a 11/12/2026 / 017865 (inovação) | — | Inclusão do campo C9_IDDCF no grupo de campos 187 | reforma |
| 16/10/2026 a 31/10/2026 / 017452 (inovação) | — | Criação do campo AI0_TOMADO - Possui Tomador | reforma |
| 16/10/2026 a 31/10/2026 / 017755 (manutenção) | — | ERROR EN FILTRO CLIENTE SMARTVIEW POSICIÓN DE TÍTULOS POR COBRAR EQU | reforma |
| 16/10/2026 a 31/10/2026 / 017674 (inovação) | — | Ajuste no compartilhamento da tabela SA1 | financeiro |
| 16/10/2026 a 31/10/2026 / 017563 (manutenção) | MATA600 | MATA600 D2_NUMSERI - Habilitar a edição de uso do campo por módulo | financeiro |
| 16/10/2026 a 31/10/2026 / 017461 (inovação) | — | Ente Governamental - Gatilho do tipo de operação no preenchimento do campo Loja | reforma |
| 19/09/2026 a 31/10/2026 / 017755 (manutenção) | — | ERROR EN FILTRO CLIENTE SMARTVIEW POSICIÓN DE TÍTULOS POR COBRAR EQU | reforma |
| 19/09/2026 a 31/10/2026 / 017452 (inovação) | — | Criação do campo AI0_TOMADO - Possui Tomador | reforma |
| 26/07/2026 a 21/08/2026 / 017563 (manutenção) | MATA600 | MATA600 D2_NUMSERI - Habilitar a edição de uso do campo por módulo | financeiro |
| 09/05/2026 a 25/07/2026 / 017461 (inovação) | — | Ente Governamental - Gatilho do tipo de operação no preenchimento do campo Loja | reforma |
| 09/05/2026 a 25/07/2026 / 017280 (legislação) | — | Adequação Entes Governamentais NT 1.40 | reforma |
| 09/05/2026 a 25/07/2026 / 017217 (manutenção) | — | Grabar pedido de venta con Dist. Entrega PAR | reforma |
| 29/03/2026 a 08/05/2026 / 016753 (inovação) | — | - Geração de Nota de Débito de Multa de Juros automática | reforma |
| 29/03/2026 a 08/05/2026 / 016579 (inovação) | — | Assistente de configuração de codificação padronizada por categoria | reforma |
| 07/12/2025 a 13/02/2026 / 016555 (legislação) | MV_lDTENTR | MV_lDTENTR Habilitar o tratamento data de entrega prev. na NF. | reforma |
| 07/12/2025 a 13/02/2026 / 015505 (legislação) | — | Reforma Trib. - Mais Neg. (Dicionário) Separação do conteúdo do campo AR2_TITORI | reforma |
| 08/11/2025 a 06/12/2025 / 016338 (legislação) | — | Data de Entrega para os itens do Pedido de Venda | reforma |
| 08/11/2025 a 06/12/2025 / 016337 (legislação) | MATA461 | Ajustes MATA461 para ente governamental (PSCONSEG-19295) | reforma |
| 08/11/2025 a 06/12/2025 / 016247 (inovação) | — | FAT - DSERFAT-32386 - AJUSTES DE CAMPOS REFORMA TR | reforma |
| 05/07/2025 a 28/08/2025 / 015827 (manutenção) | — | Pedido de Venda - Devolução ou Beneficiamento permitindo edição dos campos C5_CLIENT e C5_LOJAENT | financeiro |
| 10/05/2025 a 04/07/2025 / 015230 (manutenção) | — | Pedido de venda não respeita Cliente x Contrato de Parceria (Saida) | reforma |
| 12/04/2025 a 09/05/2025 / 015131 (manutenção) | — | Error Conduce - F2_LIQPROD EUA | financeiro |
| 15/02/2025 a 11/04/2025 / 015388 (manutenção) | — | Protheus - Cadastro de Cliente Campo A1_TPNFSE não aceita nenhum valor. | reforma |
| 12/10/2024 a 22/01/2025 / 014826 (manutenção) | — | FAT-DSERFAT-30574 - FAT- ALTERAÇÃO DO VALID C5_NAT | financeiro |
| 25/07/2024 a 11/10/2024 / 014651 (manutenção) | — | FAT - DSERFAT-30274 - SX9 ENTRE SA1 E SC5 | financeiro |
| 25/07/2024 a 11/10/2024 / 014500 (manutenção) | — | FAT - DSERFAT-30096 - C5_CLIENT | financeiro |
| 25/05/2024 a 05/07/2024 / 014200 (manutenção) | — | FAT - DSERFAT-29617 - AJUSTE X2_SYSOBJ DA SA1 - SI | financeiro |
| 30/03/2024 a 12/04/2024 / 013635 (manutenção) | — | FAT - DSERFAT-29044 - SX9 DA SA6 X SA1 | financeiro |
| 06/01/2024 a 19/01/2024 / 013218 (manutenção) | — | FAT - DSERFAT-28041 - ASSISTENTE REINF | reforma |
| // a 22/01/2025 / 014826 (manutenção) | — | FAT-DSERFAT-30574 - FAT- ALTERAÇÃO DO VALID C5_NAT | financeiro |
| // a 22/01/2025 / 014651 (manutenção) | — | FAT - DSERFAT-30274 - SX9 ENTRE SA1 E SC5 | financeiro |

---

## 4. Checklist prático: o que precisa estar no Faturamento para emitir CBS/IBS

1. **Atualização:** aplicar a expedição contínua com fontes e dicionário a partir de dez/2025. Para ND: patches da release (12.1.2510 em diante). Para compra governamental NT 1.40: expedição de julho/2026 ou posterior. Conferir `MV_LDTENTR` e `F2_FINND9` (se usar ND tipo 9).
2. **Configurador de Tributos (CFGTRIB):**
   - Criar as regras de CBS/IBS com cClassTrib, base e alíquota.
   - Garantir a alíquota reduzida (`pRedutor`) para compra governamental.
   - Criar perfil de operação próprio para ND (tipo de operação dedicado). Para diferenciar cClassTrib/alíquota por item, usar perfil de produto (página 1.4).
   - Para ND tipo 4, cClassTrib e alíquota efetiva vêm do fornecimento original.
3. **Cliente (SA1 / AI0):** marcar `AI0_ENTGOV` para entes governamentais.
4. **Pedido (SC5/SC6):** `C5_GOVOPER` (ou o facilitador "Ente Governamental"). `C6_ENTREG` ou `C5_FECENT` para a data prevista.
5. **Documento de saída (SF2/SD2):** `F2_DTENTR`, `F2_GOVOPER` e `F2_DTCOMP` (data de competência, NT 1.40, expedição 23/11/2026). Pergunte `MT460A28` quando a data vier do faturamento.
6. **TES (F4):**
   - ND: Gera Dupl = N; Atu.Estoque = N (exceto ND tipo 7 e 9); Poder Terc. = N.
   - Verificar as TES usadas no Configurador (página 1.4 e expedição sobre validação de campos SF4).
7. **Notas de débito:** parâmetros `MV_NDTES`, `MV_NDSERIE`, `MV_NDOPER` e `MV_NDCFOP`. Menu do MATA600 (manual até 12.1.2510). Ver tipos 01 a 09 e os cenários que não transmitem em homologação.
8. **Adiantamento (RA):** condição de pagamento com adiantamento, RA ligado ao pedido, compensação no MATA461 (aba Adiantamentos) e `DKN` gravada na compensação. Para venda sem RA, usar "Vínc. Nota Débito" antes da transmissão.
9. **Financeiro:** `F7T` gravada pela baixa (FINA070) e pelo RA. Rodar FINA708 para ND automática (tipos 4 e 6). Conferir LP 616 a 619 e o pergunte `MT600A`.
10. **Smart View e API:** os objetos de negócio de FATSV005, 012, 015 e 025 foram atualizados para IBS e CBS (dez/2025). Validar a visão antes de confiar nos números.
11. **Pontos de entrada, se houver regra própria:** `MT46DTEN` (data de entrega), `M600Tp4` e `M600Tp6` (ND automática).

---

## 5. Armadilhas e cuidados citados

- **Data de entrega:**
  - `C6_ENTREG` nasce com `dDataBase`. Data de hoje vai para todos os itens sem ajuste.
  - Datas diferentes geram notas separadas [1016680574].
  - O pergunte `MT460A28` sobrepõe as datas dos itens, mas não as corrige em `C9_DATENT`. Se a data não respeitar a janela da NT (até 3 meses após a saída), a transmissão rejeita (1154).
  - Para NFC-e, a data é obrigatória (1153). Para frete FOB, D ou S, a data não se grava.
  - O TDN indica o evento 112150 para atualizar a data depois da emissão.
- **Ente governamental:**
  - Tipo 1 destaca só IBS como estimativa. Tipo 2 exige nova NF no recebimento, com alíquota da data do pagamento.
  - O facilitador gera o espelho com código diferente do de origem (página 1.3). Conferir antes de faturar.
  - `gTribCompraGov` é obrigatório nas duas notas.
- **Notas de débito:**
  - TES com duplicata, estoque ou poder de terceiro bloqueia a ND (exceto estoque nos tipos 7 e 9).
  - NFS-e não aceita tipo 07 nem 08.
  - Tipo 6 com RA: vínculo só ocorre no faturamento. NDs sem chave geram 1147.
  - Não vincular nem desvincular ND de documento já transmitido.
  - Cenários 800001 a 811003 não transmitem em homologação. Não dar como testados.
  - Tipo 09 só aparece se existir `F2_FINND9`.
  - Tipo 03: cada linha precisa de nota referenciada.
- **Configurador de Tributos:**
  - A expedição descontinua a validação de campos da TES (SF4) em 12/12/2025 e de novo em 27/02/2026 (parte 2). A TES perde validação automática. Conferir a parametrização na mão.
  - Itens de CFGTRIB com ZFM (17/06/2024) e Suframa (23/10/2026) mostram casos especiais: testar.
- **Campo novo de data de competência:** `F2_DTCOMP` (NT 1.40, pacote 017965 do dicionário).
- **Parâmetro sem data definida:** `MV_LDTENTR` foi anunciado para fev/26. Confirmar se já existe no ambiente antes de planejar.
- **Dados sensíveis:** ente governamental usa campos pessoais. Ajustar acessos 192 e 193 antes de liberar.
- **Números de NT citados:** NT 2025.002 (v1.33 nas rejeições; v1.40 em ente governamental); NT 2026.005 (simples nacional); NT 2026.008 v1.00 (valor líquido do produto); Ajuste SINIEF 34/2026 (F2_FINND9) e SINIEF 49/25 (ND perda em estoque).
- **Histórico de PIS/COFINS:** citados só em itens de 2025 (DSERFAT-31015, 06/02/2025; DVARMIL-9507, 14/11/2025). Nenhum item de 2027+ menciona PIS/COFINS.

---

## 6. Páginas lidas

**Reforma (arquivo reforma-tributaria.md):**

- [1013622209] Reforma Tributária
- [1016680574] Data prevista de entrega
- [1013622224] Ente Governamental
- [1013624241] Eventos NFE - Faturamento (sem versão publicada)
- [1013620273] Notas de Débito (NF-e: finNFe = 6 - NT 2025.002)
- [1139416561] FAQs - Notas de Débito
- [1139417527] FAT0001 - Documentos referenciados (DKN) das Notas de Débito Tipo 6 com e sem RA
- [1139417616] FAT0002 - Geração automática de Notas de Débito Tipo 4 e Tipo 6 pelo FINA708

**Expedição (arquivo expedicao-continua-faturamento.md), lidas por grep e script:**

- [568924887] Expedição Contínua - Faturamento - P12 (raiz)
- [521997859] Pacotes de Atualização - Faturamento (itens por categoria e data)
- [568925032] Pacotes de Atualização - Faturamento - Dicionário (pacotes por período)
