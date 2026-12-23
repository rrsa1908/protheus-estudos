# Faturamento (SIGAFAT): catálogo de pontos de entrada

Fonte: TDN, "Pontos de Entrada - Faturamento - Protheus 12", lido em 22/12/2026. Arquivo: `secoes/pontos-de-entrada-faturamento.md`.

Cobertura: 603 páginas de PE, todas listadas. Há duplicadas, rascunhos e notas que não são PE; estão marcadas. O índice do TDN (471925923) é a 604a página.

Como ler: descrições resumidas por mim. "-" significa que a página não informa (ou não há o quê informar). "n/i" é página sem conteúdo publicado. A coluna fonte usa o programa citado na página; quando a página cita só ".PRW", usa a rotina do grupo, por inferência. O grupo de cada PE também é classificação minha.

Antes de codificar, abrir a página pelo pageId e conferir o fonte no release.

## 1. Catálogo por rotina

| Grupo | Qtde |
|---|---|
| Pedido de Venda (MATA410), liberação por regras (FATA210) e resíduos | 89 |
| Liberação de pedidos (MATA440) e reservas (MATA430) | 36 |
| Liberação de estoque (MATA455/456) | 19 |
| Crédito (MATA450, MaAvalCred) | 33 |
| Documento de Saída (MATA460/461), numeração, título e impostos | 73 |
| Transmissão e XML | 2 |
| Exclusão do Documento de Saída (MATA521) | 17 |
| Orçamentos (MATA415/416) | 35 |
| Oportunidade, proposta e banco de conhecimento (FATA300/320/340/600) | 25 |
| Contrato de parceria (FATA400) | 5 |
| Clientes (MATA030/CRMA980) e análise CRD | 21 |
| Produtos, grade e consumo | 7 |
| Tabela de preços e regras de desconto (OMSA010, FATA080) | 19 |
| Vendedores, transportadoras, condições, moedas, produto x cliente, metas | 29 |
| Comissões (MATA490/530) | 17 |
| NCC/NDC, notas de débito e faturas localizadas (MATA465/467/468/500/600) | 43 |
| Remitos e localizações (MATA462) | 24 |
| Integrações (EAI, EDI, TOTVS Colaboração) | 12 |
| Portais (PGV, Portal do Cliente e do Vendedor) | 70 |
| Contabilização | 2 |
| Relatórios | 2 |
| Outras rotinas e páginas soltas | 23 |

### Pedido de Venda (MATA410), liberação por regras (FATA210) e resíduos

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A410BLCO | MATA410 | Altera itens de bonificação após gravar o pedido, um por item | 1 aHeader; 2 aCols do bônus | aCols | 6784029 |
| A410BONU | MATA410 | Substitui o cálculo padrão de bônus | 1 aCols; 2 posições prod/qtd/TES | array {prod,qtd,TES} | 6784030 |
| A410BPRC | MATA410 | Controla acesso à planilha de formação de preços | - | lógico | 6784031 |
| A410BPRO | MATA410 | Exibe ou inibe botão Estrutura de Produtos | - | lógico | 6784032 |
| A410CONS | MATA410 | Adiciona botões na EnchoiceBar do pedido | - | array de botões | 6784033 |
| A410EXC | MATA410 | Valida exclusão do pedido de venda | - | .F. impede | 6784034 |
| A410GVLD | MATA410 | Altera campos da grade após validar produto | linhas aCols; linha; campo | Nil | 6784036 |
| A410PLAN | MATA410 | Controla acesso ao botão Planilha Financeira | - | - | 108659113 |
| A410PVCL | MATA410A | Define o código do vendedor no pedido | cCampo | tipo do campo | 6784546 |
| A410RNF | MATN410A | Altera filtro das NF de entrada na devolução (Retornar) | PARAMIXB[1..4] | - | 623896913 |
| A410TAB | MATA410A | Obtém preço de lista (A410Tabela) | produto, tabela, linha, qtd, cliente, loja, lote | Nil (doc) | 6784037 |
| A410VTIP | MATA410A | Valida gravação com condição de pagamento tipo 9 | - | lógico | 6784540 |
| FT210BRW | FATA210 | Filtra pedidos bloqueados por regra/verba antes do browse | - | Nil | 6784083 |
| FT210COR | FATA210 | Altera regras e cores da Liberação por Regras | aCores | aCores | 6784496 |
| FT210LEG | FATA210 | Configura legenda da Liberação por Regras | array | array | 6784497 |
| FT210LIB | FATA210 | Após liberar pedido bloqueado por regra; SC5 posicionado | - | Nil | 6784084 |
| FT210MNU | FATA210 | Menu da Liberação por Regras antes do browse | - | Nil | 6784085 |
| FT210OPC | FATA210 | Permite interromper liberação de regra/verba antes da transação | nOpca (1 confirmou) | 0 interrompe | 6784086 |
| FtNRunFlCx | FATXJOB | Permite não gerar fluxo de caixa ao incluir pedido | - | lógico | 269071293 |
| FTQTDMIN | FATXFUN | Valida quantidade vendida contra lote mínimo (FtVldQtVen) | - | lógico | 6784125 |
| GEM410LI | MATV410A | Valida linha do pedido na navegação e na gravação | linha em processamento | - | 660560160 |
| GEMXGRCVND | MATA410 | Manutenção da condição de pagamento do pedido (template GEM) | nOpca, pedido, condição | - | 6784609 |
| GMMA410BUT | MATA410 | Botões na Enchoice do pedido | nOpc | array de botões | 6784493 |
| M410ABN | MATA410 | Quando inclusão/operação do pedido não é confirmada | - | Nil | 6784141 |
| M410ACDL | MATA410 | Valida item liberado com ordem de separação, na mudança de linha | - | lógico | 6784452 |
| M410AGRV | MATA410 | Antes de gravar, em inclusão/alteração/exclusão (A410Grava) | nOpcao 1,2,3 | Nil | 6784142 |
| M410ALOK | MATA410 | Antes de alterar, excluir ou copiar pedido | - | .T. prossegue | 6784143 |
| M410CODBAR | MATA410 | Rotina própria de código de barras | nOpc, oGetD | Nil | 6784144 |
| M410EBAR | MATA410X | Preenche outras colunas após leitura por código de barras | - | - | 58720659 |
| M410FLDR | MATA410 | Inibe folder Rentabilidade na planilha | array | .F. inibe | 6077187 |
| M410FSQL | MATA410 | Filtro SQL na mBrowse de pedidos | - | cFilSQL | 6784477 |
| M410GET | MATA410 | Antes de montar a tela de alteração | - | nenhum | 6784145 |
| M410ICM | MATA410 | Altera ICMS mostrado na planilha financeira | nItem | variáveis alteradas direto | 6784146 |
| M410INIC | MATA410 | Antes da tela de inclusão; valida usuário e preenche campos | - | Nil | 6784147 |
| M410IPI | MATA410 | Altera IPI mostrado na planilha financeira | - | valor IPI | 6784148 |
| M410lDel | MATA410 | Valida exclusão de item na alteração do pedido | lógico | .T. permite | 6784565 |
| M410LIOK | MATA410 | Validação de linha do pedido (LinhaOk) | objeto diálogo | .T./.F. | 6784149 |
| M410PCDV | MATA410 | Após preencher grid na devolução de compras (A410ProcDv) | cAlias | Nil | 6784150 |
| M410PLNF | MATA410 | Após cálculo de impostos, ao acessar planilha financeira | - | - | 6787794 |
| M410PSDC | MATN410 | Antes da gravação do pedido na inclusão (A410Grava) | - | - | 657058410 |
| M410PVNF | MATA410X | Antes de gerar NF a partir do pedido (MA410PVNFS) | nReg (recno) | lContinua | 6784152 |
| M410REC | MATA410 | Reprocessa fluxo de caixa com títulos anteriores à database | PARAMIXB[1],[2] | - | 54429202 |
| M410REMB | MATA410 | Remessa para beneficiamento: decide empenho do produto | código produto | lógico | 6784472 |
| M410RLIB | MATN410 | Após gravar pedido; refaz liberações de estoque | PARAMIXB[1] | aNovSal (SDC) | 657062279 |
| M410SOLI | MATA410 | Altera ICMS-ST mostrado na planilha | - | aSolid | 6784154 |
| M410STTS | MATA410 | Após incluir, alterar, excluir, copiar ou devolver pedido | nOper 3,4,5... | nenhum | 6784155 |
| M410TIP9 | MATA410A | Substitui validação M410Tipo9 (condição tipo 9) | - | lógico | 6784156 |
| M410VCT | MATA410 | Altera vencimento e valor das parcelas na planilha financeira | PARAMIXB[1],[2] | duplicatas | 237396627 |
| M410VIS | MATA410 | Antes da visualização do pedido | - | Nil | 6784157 |
| M410VRES | MATA410 | Após confirmar eliminação de resíduos, antes da transação | - | lConfirma | 6784158 |
| MA410BOM | MATA410 | Inclui componentes da estrutura do produto no pedido | aBom | Nil | 6784266 |
| MA410COR | MATA410 | Altera cores do browse de pedidos (com MA410LEG) | - | cores | 235324204 |
| MA410COR | MATA410 | Altera cores de status do pedido (com MA410LEG) | aCores (mudou na P12) | aNovCor | 6784267 |
| MA410DEL | MATA410 | Antes de apagar registro do SC5 | registro | nenhum | 6784268 |
| MA410LEG | MATA410 | Altera textos da legenda de status | aLegen | aNovLeg | 6784269 |
| MA410MNU | MATA410 | Opções de menu do pedido antes do browse | - | Nil | 6784270 |
| MA410PR | MATA410 | Na validação de linha com opcionais | - | - | 63276419 |
| MA410RPV | MATA410 | Altera ou inibe valores da rentabilidade | aRentab | aRentab | 6784271 |
| MA410VLD | MATV410 | Valida cancelar inclusão/alteração do pedido | nOpcao (1 inc/alt; 2 exc) | .T. cancela a operação (doc) | 479827493 |
| MA410VLD | MATA410 | Trata não confirmação de inclusão/alteração | nOpcao (1 ok; 2 não) | .T. encerra | 6784272 |
| MAAVSC5 | FATXFUN | Após eventos do cabeçalho do pedido (MaAvalSC5) | código do evento (1 implant., 2 estorno...) | - | 6783814 |
| MALIBREG | MATA410 | Após liberação de regra | número do pedido | Nil | 6784302 |
| MRatLOk | MATA410 | Valida rateio digitado no pedido (A410RatCC) | aHeader/aCols | lógico | 6784528 |
| MT410ACE | MATA410 | Controla acesso: excluir, visualizar, resíduo, copiar, alterar | nOpc 1 a 4 | lContinua | 6784346 |
| MT410ALT | MATA410 | Após gravar alterações (A410Altera) | - | Nil | 6784347 |
| MT410BRW | MATA410 | Antes da mBrowse de pedidos | - | nenhum | 6784348 |
| MT410CPY | MATA410 | Na cópia; altera aCols e Enchoice antes da tela | - | nenhum | 6784349 |
| MT410INC | MATA410 | Após gravar inclusão (A410Inclui) | - | Nil | 6784350 |
| MT410PC | MATA410 | Valida condição de pagamento tipo 9 (A410Tipo9) | - | - | 6784351 |
| MT410ROD | MATA410 | Na montagem/alteração do rodapé do pedido | PARAMIXB[1..5] | - | 6784352 |
| MT410TOK | MATA410 | Ao salvar o pedido; confirma a operação | - | .T. prossegue | 479827791 |
| MT410TOK | MATA410 | OK em incluir, alterar, copiar, excluir | nOpc | .F. não grava | 6784353 |
| MT410TRV | MATA410A | Desliga lock SA1/SA2/SB2 na alteração/efetivação | PARAMIXB[1..3] | - | 187531533 |
| MT500ANT | MATA410 | Antes da eliminação de resíduo, por SC6 | - | .T. processa | 6784385 |
| MT500APO | MATA410 | Após eliminação de resíduo, por SC6 | - | qualquer | 6784386 |
| MTA410 | MATA410 | Valida a tela toda do pedido | - | lógico | 6784388 |
| MTA410BR | MATA410 | Converte código de barras no código do SB1 | código de barras | código | 6784389 |
| MTA410E | MATA410 | Após deletar item no SC6 | - | nenhum | 6784390 |
| MTA410I | MATA410 | Durante a gravação, por item (A410Grava) | nItem | Nil | 6784391 |
| MTA410T | MATA410 | Executado para todos os itens do pedido | - | array de campos (doc) | 6784392 |
| MTA410V | MATA410 | Na visualização do pedido, após apresentar | - | Nil | 6784393 |
| MTA500FIL | MATA | Condição extra no WHERE da eliminação de resíduos | - | Nil | 6784421 |
| MTA500FTR | MATA500 | Condição extra no filtro da markbrowse de resíduos | - | Nil | 6784422 |
| MTA500PROC | MATA410 | Na confirmação da eliminação de resíduo (Ma500Proc) | - | - | 6784423 |
| MTA500QRY | MATA500 | Condição extra na query da eliminação de resíduos | - | string | 6784424 |
| MTVLDGRD | MATA410 | Valida célula da grade de produtos (MatVldGGrd) | cProduto | - | 6784435 |
| P410PRECO | MATN410B | Altera total e preço de lista na planilha financeira | PARAMIXB[1..3] | valores | 924590270 |
| PVADTINC | FINXAPI | Bloqueia inclusão de adiantamento no pedido (venda e compra) | - | - | 160105847 |
| PVORDGRL | MATA410 | Substitui preenchimento da linha de grade (com PVORDGRC) | código de referência | array da linha | 6784443 |

### Liberação de pedidos (MATA440) e reservas (MATA430)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A440BUT | MATA440 | Adiciona botões na Liberação de Pedidos | - | array de botões | 6784040 |
| A440F4AE | MATA440 | Tecla F4: consulta autorizações de entrega | nit | array | 6784041 |
| A440STK | MATA440 | Substitui quadro de saldo no F4 da liberação | array | rotina de saldo | 6784042 |
| M430COR | MATA430 | Atualiza legenda do Controle de Reservas (MATA430) | - | - | 48693801 |
| M430DOK | MATA430 | Valida exclusão de linha da reserva | - | - | 65208919 |
| M430FIL | MATA430 | Filtro no cadastro de reservas | - | cFiltro | 6784163 |
| M430LEG | MATA430 | Cria novas legendas em Reservas | - | - | 48693781 |
| M430LIOK | MATA430 | LinhaOk do Controle de Reservas | - | - | 61210674 |
| M430TOK | MATA430 | Valida inclusão/alteração de reserva | vetor | nulo (doc) | 6784512 |
| M440ACOL | MATA440 | Altera aCols na liberação do pedido (AfterCols) | aCols | - | 6784508 |
| M440FIL | MATA440 | Filtro na mBrowse de pedidos da liberação | - | string filtro | 6784164 |
| M440SC9I | MATA440 | Grava campos de usuário no SC9 antes da autorização | array | qualquer | 6784165 |
| M440STTS | MATA440 | Após fechar transação da liberação manual | - | nenhum | 6784166 |
| M460DEL | MATA440 | Após estorno da liberação do pedido | - | nenhum | 6784178 |
| MA430BUT | MATA430 | Botões em Outras Ações das Reservas | nOper | array | 6784282 |
| MA430MNU | MATA440 | Menu do Controle de Reservas | - | Nil | 6784283 |
| MA430PEX | MATA440 | Antes de excluir reserva (SC0) | - | .T. permite | 6784284 |
| MA440COR | MATA440 | Altera regras e cores da liberação (MATA440) | aCores | aCores | 6784501 |
| MA440GRLT | MATA440 | Na gravação da liberação; otimiza lote/localização | produto, local, qtd, lote... | qualquer | 6784285 |
| MA440MNU | MATA440 | Menu da liberação de pedidos | - | Nil | 6784287 |
| MA440SC6 | MATA440 | Valida cada SC6 ao liberar (FillGetDados) | alias SC6 | .F. descarta | 6784504 |
| Ma440VLD | MATA440 | Na confirmação da liberação do pedido | - | .F. bloqueia | 6784532 |
| MSC0430A | MATA440 | Após gravar cada item da reserva | - | qualquer | 6784313 |
| MT430ELIM | MATA430 | Após eliminar resíduo da reserva, fora da transação | número da reserva | - | 6784584 |
| MT430ELV | MATA430 | Antes de eliminar resíduo da reserva | - | - | 88901076 |
| MT430VLD | MATA430 | Valida tipo de reserva (A430VlBox) | cReserva, cDoc | lógico | 6784361 |
| MT440AT | MATA440 | Antes de visualizar liberação; impede a rotina | - | lógico | 6784362 |
| MT440FIL | MATA440 | Filtro SC6 na liberação de pedidos | - | expressão | 6784363 |
| MT440GR | MATA440 | Após confirmar liberação manual | opção | lógico | 6784364 |
| MT440LIB | MATA440 | Redefine quantidade a liberar do item | nQtdLib | nova quantidade | 6784365 |
| MT440VLD | MATA440 | Inibe liberação automática de pedido | - | lógico | 6784366 |
| MTA440AC | MATA440 | Mais campos na tela de liberação | - | array de campos | 6784397 |
| MTA440C5 | MATA440 | Campos alteráveis na liberação manual | - | aCampos | 6784398 |
| MTA440C9 | MATA440 | Na gravação da liberação, por item, após SA1 | - | nenhum | 6784399 |
| MTA440L | FATXFUN | Quantidade a abater do saldo (A440VerSB2) | - | nQuant | 6784400 |
| MTA455VL | MATA455 | Valida seleção de lote/endereço na liberação do pedido | ParamIxb[1] | - | 1131832876 |

### Liberação de estoque (MATA455/456)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A455SLT1 | MATA455 | Personaliza browse de lotes (MATA455) | estrutura da tabela | Nil | 6784043 |
| A455SLT2 | MATA455 | Personaliza browse de lotes, segunda etapa | - | Nil | 6784044 |
| A455VENC | MATA455 | Controla exibição de lotes vencidos | array | lUsaVenc lógico | 6784610 |
| M455FIL | MATA455 | Complementa filtro da Liberação de Estoque | - | cRet | 6784171 |
| M456FIL | MATA456 | Complementa filtro da Liberação de Crédito/Estoque | - | cRet | 6784172 |
| MA455COR | MATA455 | Cores do browse de liberação crédito/estoque | aCores | array | 6784291 |
| MA455MNU | MATA455 | Menu antes do browse (MATA455) | - | Nil | 6784292 |
| MTA455E | MATA455 | Valida liberação automática de bloqueio de estoque | 1 ok; 2 cancela | nOpca | 6784549 |
| MTA455I | MATA455 | Após gravar liberação de estoque | - | nenhum | 6784408 |
| MTA455ML | MATA455 | Antes da markbrowse de lotes; total selecionado | ParamIxb[1] | total | 6784409 |
| MTA455NL | MATA455 | Após gravar nova liberação de estoque | - | nenhum | 6784410 |
| MTA455P | MATA455 | Após liberar estoque; pode impedir | nOpcA | lógico | 6784411 |
| MTA455SLD | MATA455 | Manipula aSaldos de lotes/endereços após confirmar | PARAMIXB[1],[2] | - | 6784412 |
| MTA455VL | MATA455 | Valida seleção de lote/endereço | alias TRB | lógico | 6784562 |
| MTA456I | MATA456 | No botão "Lib. Todos" (MATA456) | - | qualquer | 6784413 |
| MTA456L | MATA455 | Após gravar todas as liberações manuais (SC9) | nOpca 1,3,4 | qualquer | 6784414 |
| MTA456MNU | MATA455 | Menu antes do browse (MATA456) | - | Nil | 6784415 |
| MTA456P | MATA455 | Ao clicar botões da liberação manual | - | qualquer | 6784416 |
| MTA456R | MATA455 | Após rejeição de crédito/estoque | - | nenhum | 6784417 |

### Crédito (MATA450, MaAvalCred)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| F410BLQC | FATA410 | Retorna motivo específico de bloqueio de crédito (FATA410) | motivo e texto atuais | aMotExec | 1097728666 |
| M450ABRW | MATA450 | Filtra clientes na Análise de Crédito (MATA450A) | cQuery | query | 6784456 |
| M450AROT | MATA450 | Inclui rotinas no menu da Análise de Crédito | - | aMyRot | 6784167 |
| M450BRW | MATA450A | Manipula dados exibidos na análise manual de crédito | array de dados | aBrowse | 6784592 |
| M450CMAN | MATA450 | Na liberação/rejeição manual de crédito por cliente | Paramixb[1] 1 libera;3 rejeita | lógico | 6784168 |
| M450FIL | MATA450 | Complementa filtro da análise de crédito do pedido | - | cFiltro | 6784169 |
| M450FLB | MATA450 | Altera filtro após parâmetros iniciais | filtro atual | filtro | 6784499 |
| M450LEG | MATA450 | Altera cores do browse de liberação de crédito | aCores | aCores | 6784170 |
| MA450COR | MATA450 | Textos de legenda na liberação (MATA450, com MA455COR) | aLegen | array | 6784288 |
| MA450MNU | MATA450 | Menu antes do browse (MATA450) | - | Nil | 6784289 |
| MA450PED | MATA450 | Na avaliação automática de crédito por pedido | cPedido | Nil | 6784290 |
| MAAVCRED | MATA450 | Substitui a avaliação de crédito padrão | dados do pedido | caracter ou lógico | 6784300 |
| MAAVCRFIN | MATA050 | Substitui a query da avaliação de crédito financeiro | ParamIxb[1..3] (query) | query | 309397444 |
| MAAVCRPR | FATXFUN | Após avaliação padrão de crédito (MaAvalCred) | cliente, loja, valor do item | .F. bloqueia | 6784301 |
| MT450ABT | MATA450A | Botões na análise de crédito de cliente | array | array | 6784491 |
| MT450COLS | MATA450 | Altera linha do aCols na liberação manual | aHeader, aCols | aCols | 6784367 |
| MT450END | MATA450 | Na avaliação automática de crédito por pedidos (fim) | - | Nil | 6784368 |
| MT450FIL | MATA450 | Filtro na avaliação automática de crédito | - | cFiltro | 6784369 |
| MT450FIM | MATA450 | Fim da liberação manual de crédito por pedido | pedido | Nil | 6784370 |
| MT450ITE | MATA450 | Por pedido, na avaliação automática de crédito | pedido | Nil | 6784371 |
| MT450MAN | MATA450 | Antes da liberação manual; pode abortar | - | .T. continua | 6784372 |
| MT450QRY | MATA450 | Filtro da query na avaliação automática | PARAMIXB[1] | cFiltro | 6784373 |
| MT450TPLI | MATA450 | Verifica/altera tipo de liberação de crédito | cLiber | novo tipo | 6784374 |
| MTA450CL (MATA450) | MATA450 | Liberação manual de crédito por cliente (Ma450ClMan) | nOpcao 1/3, aPedidos | Nil | 6784401 |
| MTA450CL (MATA450A) | MATA450A | Valida liberação manual por cliente (MATA450A) | nOpca, aRegSC6 | - | 6784533 |
| MTA450CO | MATA450 | Substitui consulta padrão de saldo em estoque | - | nenhum | 6784402 |
| MTA450I | MATA450 | Após atualizar liberação do pedido | opção | nenhum | 6784403 |
| MTA450LIB | MATA450 | Valida item na liberação manual (A450LibMan) | pedido, item | lógico | 6784404 |
| MTA450R | MATA450 | Após rejeição de item na liberação | - | nenhum | 6784405 |
| MTA450RP | MATA450A | Após rejeição do pedido na análise de crédito | array tipo/código | - | 6784567 |
| MTA450T | MATA450 | Após atualizar SC9 na liberação | - | nenhum | 6784406 |
| MTA450T2 | MATA450 | Na avaliação automática por pedidos | - | Nil | 6784407 |
| MTVALAVC | MATA450 | Altera valor enviado à avaliação de crédito | aAval (origem, valor) | nValor | 6784433 |

### Documento de Saída (MATA460/461), numeração, título e impostos

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| (erro rateio frete DCL) | MATA461 | Corrige rateio de frete ao compilar template DCL | - | - | 691443915 |
| CHGX5FIL | MATA461 | SX5 compartilhada com tabela 01 exclusiva: controla numeração | - | - | 642176751 |
| FATTRAVSA1 | FATXFUN | Controla lock da SA1 e gravação dos saldos | PARAMIXB[1],[2] | - | 636530599 |
| FTJNFSB2 | MATA461 | Ao fim do job de atualização de estoque das saídas | pedidos envolvidos | Nil | 6784124 |
| M040SE1 | MATA461 | Após gravar todos os títulos a receber (a040DupRec) | - | qualquer | 6784138 |
| M410ALDT | MATA410X | Altera database ao clicar Prep. Doc. de Saída | - | - | 26120876 |
| M4601DUP | MATA461 | Uma vez por documento com título NF; define 1a parcela | código de parcela | código parcela | 6784173 |
| M460ATEC | MATA461 | Após incluir/transferir base instalada (Assist. Técnica) | - | qualquer | 6784174 |
| M460COND | MATA461 | Altera data inicial usada na condição de pagamento | - | data | 6784176 |
| M460CUST | MATA461 | Ajusta custo ao atualizar acumulados (MaAvalSD2) | aCusto | aNovCusto | 6784177 |
| M460FIL | MATA461 | Filtro AdvPL da markbrowse de geração do documento | - | condição ADVPL | 6784179 |
| M460FIM | MATA461 | Após gravar NF de saída, fora da transação | 1 número; 2 série; 3 cliente; 4 loja | nenhum | 6784180 |
| M460GCUS | MATA461 | Trata custo antes de gravar (MaAvalSD2) | aValores | aNovVal | 6784181 |
| M460ICM | MATA461 | Recalcula ICMS via variáveis privadas | - | variáveis alteradas | 6784182 |
| M460IMPF | MATA461 | Obtém número da impressora fiscal antes de gerar | - | array | 6784183 |
| M460INSS | MATA461 | Após cálculo do INSS; altera valor | nTotInss | nTotInss | 6784184 |
| M460IPI | MATA461 | Altera IPI por item (SC9 posicionado) | nItem | valor IPI | 6784185 |
| M460IREN | MATA461 | Calcula IRRF na 1a parcela (ED_CALCIRF/A1) | IRRF calculado | valor IRRF | 6784186 |
| M460ISS | MATA461 | Retorna alíquota de ISS (TES F4_ISS e F4_LFISS = S) | - | percentual | 6784187 |
| M460ITPD | MATA461 | Antes do rateio de despesas acessórias | array | mesmo array | 6784188 |
| M460MARK | MATA461 | Valida pedidos marcados antes de gerar notas | cMark, lInvert | lExecuta | 6784189 |
| M460MKB | MATA461 | Condição avaliada no processamento da NF | - | condição | 6784190 |
| M460MOED | MATA461 | Altera moeda do título gerado | cMoedaTit | cMoedaTit | 6784589 |
| M460NITE | MATA461 | Define quantidade de itens SC9 por nota (quebra) | PARAMIXB[1] itens já adicionados | numérico | 6784191 |
| M460NOTA | MATA461 | Ao fim do processamento de todas as notas marcadas | alias da tabela | Nil | 6784192 |
| M460NUM | MATA461 | Após escolher série; permite trocar série/número | itens SC9 | nenhum | 6784193 |
| M460ORD | MATA461 | Altera chave de ordenação do SC9 (afeta quebra) | chave | chave | 6784194 |
| M460PRC | MATA461 | Rotina própria de conversão do preço unitário | nPrcVen, nPrcUnit | aValor | 6784195 |
| M460PROC | MATA461 | Após IndRegua/seleção do SC9 | nIndex+1 | nenhum | 6784196 |
| M460QRY | MATA461 | Altera query da seleção do SC9 e rateios | 1 query; 2 código | cQuery | 6784197 |
| M460QUEB | MATA461 | Decide quebra do documento quando não há quebra padrão | ParamIxb[1],[2] | lógico | 6784198 |
| M460RAT | MATA461 | Após rateio de despesas; acrescenta dados em aRateio | aRateio | aRateio | 6784543 |
| M460RTPD | MATA461 | Altera array antes do rateio (sem mudar estrutura) | ParamIxb | ParamIxb | 6784199 |
| M460SER | MATA461 | Série da NF fora de Brasil/Colômbia (MV_FACTAUT=S) | - | série | 6784200 |
| M460SOLI | MATA461 | Calcula base e valor de ICMS-ST | _nItem, item SC6, margem etc. | array | 6784201 |
| M460SQNF | MATA461 | Número da NF fora de Brasil/Colômbia (MV_FACTAUT=S) | pedidos marcados | número | 6784202 |
| M460VISS | MATA461 | Após cálculo do ISS; substitui o valor | ISS calculado | valor ISS | 6784203 |
| M461ACRE | MATA461 | Altera acréscimo financeiro | preços, acréscimo | nAcresFin | 6784502 |
| M461ADT | MATA461 | Decide se item do pedido será faturado | PARAMIXB[1],[2] | lógico | 701686197 |
| M461COR | MATA461 | Altera cores de status da Preparação (com M461LEG) | - | cores | 367241829 |
| M461COR | MATA461 | Altera cores do browse de NF (com M461LEG) | cores padrão | aCores | 6784204 |
| M461DINF | MATA461 | Mensagem quando MV_DATAINF=T e pedido não fatura | array | - | 6784524 |
| M461DUPCR | MATXATU | Título a crédito p/ fornecedor na devolução de compras | array | nRecno | 6784541 |
| M461GRVTAB | MATA461 | Recnos de títulos para zerar saldo após NF | aRecnos | aRecnos | 6784470 |
| M461IMPF | MATA461 | Nota de release sobre M461IMPF (localização Brasil; só PDF) | - | - | 189302009 |
| M461LEG | MATA461 | Altera legendas da Preparação (com M461COR) | - | legendas | 368902375 |
| M461LEG | MATA461 | Altera textos da legenda (com M461COR) | legenda padrão | aLegenda | 6784205 |
| M461LSF2 | MATA461 | Após gravar dados da NF; grava campos no SF2 | - | Nil | 6784206 |
| M461NNF | MATA461 | Ao obter número do documento (antes/depois de validar) | bloco número; flag momento | Nil | 6784207 |
| M461RTFI | MATA461 | Escolhe quais títulos SE1 processar no cálculo | recno SE1 | lógico | 6784208 |
| M461SB3 | MATA461 | Antes de atualizar consumo mensal SB3 | array | lógico | 6784453 |
| M461SER | MATA461 | Após escolher série; define série e número da NF | - | - | 46072846 |
| M461SLD | MATA461 | Valida saldo de lote/endereço antes de faturar | - | lógico | 356811089 |
| M461TRV | MATA461 | Desliga lock da SB2 na geração do documento | - | - | 127959512 |
| M461VTot | MATA461 | Verifica total da NF e condição antes de gerar | nTotal, recno SE4 | .F. não gera | 6784607 |
| MA461EST | MATA461 | Valida estorno de item liberado | - | .F. impede | 6784293 |
| MA461NNF | MATA461 | Mostra número gerado via SD9; chamado duas vezes | cDocRet, momento | - | 6784608 |
| MA461ROT | MATA461 | Opções no menu aRotina da preparação | - | aRet | 6784294 |
| MATATUSL | MATXATU | Ao gerar e ao baixar título; saldo do cliente | - | - | 45219940 |
| ME4_COND | MATA461 | Após calcular parcelas; substitui condição e recalcula | condição; SE4 posicionado | array de 6 | 6784308 |
| MSD2460 | MATA461 | Após gravar cada item no SD2 | alias SD2; atualiza estoque? | nenhum | 6787795 |
| MT460EST | MATA461 | Antes de estornar SC9 (posicionado) | - | .T./Nil continua | 6784375 |
| MT461VCT | MATA461 | Altera vencimentos e valores do título na NF | aVencto, aTitulo | aVencto | 6784498 |
| MTAITNFS | MATA461 | Altera máximo de itens por NF de saída | 1 padrão; 2 array | novo máximo | 6784461 |
| MTASF2 | MATA461 | Após gravar quase todos os campos do SF2 (A460GeraF2) | - | nenhum | 6784429 |
| MTVALRPS | MATXFUNA | Valida série e número na emissão do RPS | cSerNF, cNumNF | lFatura | 6784434 |
| NFSVLNUM | MATXFUNA | Valida número de NF digitado na geração | cNumero | lógico | 6784437 |
| PM461PRCV | MATA461 | Define preço de venda usado no rateio do documento | PARAMIXB[1],[2] | preço | 924590324 |
| PM461UNIT | MATA461 | Define preço unitário usado no rateio do documento | PARAMIXB[1],[2] | preço | 924590353 |
| QRYDESON_Ponto | FATXFUN | Filtro na query dos itens da desoneração da folha | Paramixb[1] | - | 224116443 |
| SF2460I | MATA461 | Após atualizar SF2/SD2 e contabilização on-line | - | nenhum | 6784447 |
| SX5NOTA | MATA461 | Filtra séries de NF consideradas na geração | PARAMIXB[1..4] | - | 471926355 |
| SX5NOTA | MATXFUNA | Filtra séries válidas na geração da nota | - | .T./.F. | 6784448 |

### Transmissão e XML

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| LOCXPERG | MATA461 | Troca grupo de perguntas na geração de documento (LocxNF) | nTipo | aPerg | 6784130 |
| PE01NFESEFAZ | MATA461 | Altera volume, espécie e pesos no XML da NF-e | PARAMIXB[1..14] | arrays XML | 286021342 |

### Exclusão do Documento de Saída (MATA521)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| M520BROW | MATA521 | Antes do browse de exclusão; filtro/exibição | - | qualquer | 6784241 |
| M520EXC | MATA520 | Início do Mata520 (exclusão de NF); sem PE exibe help | - | nenhum | 6784242 |
| M520FIL | MATA521 | Filtro AdvPL na tela de exclusão do documento | - | - | 651938017 |
| M520QRY | MATA521 | Altera query do filtro inicial da Exclusão de Doc. Saída | 1 query; 2 código | cQuery | 6784542 |
| M520SF3 | MATA521 | Após excluir SF3 de saída (A520Dele) | - | nenhum | 6784243 |
| M521CART | MATA521 | Após excluir cada item; pedido volta à carteira? | - | lógico (.T. carteira) | 6784244 |
| M521CDEL | MATA521 | Após verificar amarração fatura x solicitação | - | lógico | 6784510 |
| M521DNFS | MATA521 | Após lançamentos contábeis da exclusão (MaDelNfs) | ParamIxb[1] | - | 6784511 |
| M521LpSD9 | MATA521 | Controla limpeza do SD9 na exclusão (MV_TPNRNFS=3) | - | - | 709410411 |
| M521TRAN | MATA521 | Define se cancelamento da NF será transmitido | - | lógico | 418678830 |
| MA520SE1 | MATA521 | Após verificar vínculo da condição com condição de venda | - | lógico | 6784509 |
| MA580F2V | MATA580 | Na limpeza mensal; permite excluir notas de saída | PARAMIXB[1..7] | - | 832641364 |
| MS520DEL | MATA521 | Antes de excluir o registro SF2 (MaDelNfs) | - | Nil | 6784310 |
| MS520NCA | MATA460 | Título origem MATA460, antes de montar arrays (A520Dele) | - | nenhum | 6784311 |
| MS520VLD | MATA521 | Valida ou não a exclusão da nota (MATA521) | - | lógico | 6784312 |
| MSD2520 | MATA521 | Antes de excluir registro do SD2 | - | nenhum | 6784314 |
| MV_LOGEXNF (boletim) | MATA521 | Log na exclusão de NF eletrônica (boletim MV_LOGEXNF) | - | - | 181964524 |

### Orçamentos (MATA415/416)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A415CANC | MATA415 | Grava dados no SCJ ao cancelar orçamento | PARAMIXB[1] | - | 817658318 |
| A415LIOK | MATA415 | Valida linha do orçamento (GetDb) | - | - | 6784038 |
| A415PLAN | MATA415 | Exibe ou não a Planilha Financeira | - | - | 90277467 |
| A415TBPR | MATA415 | Altera tabela de preços gravada na proposta | array | cTabCli | 6784573 |
| A415TDOK | MATA415 | TudoOk do orçamento de venda | - | - | 6784039 |
| M415CANC | MATA415 | Regras no cancelamento de orçamento | - | - | 6784159 |
| M415COPIA | MATA415 | Permite ou não copiar orçamento | - | .T./.F. | 6784160 |
| M415FSQL | MATA415 | Filtro SQL na mBrowse de orçamentos | - | - | 143655488 |
| M415GRV | MATA415 | Após transação de inclusão/alteração/exclusão de orçamento | 1,2,3 | Nil | 6784161 |
| M415ICM | MATA415 | Altera ICMS da planilha financeira | PARAMIXB[1] | variáveis _BASEICM etc. | 185729394 |
| M415IPI | MATA415 | Altera IPI por item na Planilha Financeira | PARAMIXB[1] | valor IPI | 679158390 |
| M415NCPO | MATA415 | Inibe campos do orçamento (mantidos na TMP1) | - | - | 102924503 |
| M415SOLI | MATA415 | Altera ICMS-ST da planilha do orçamento | array | aSolid | 6784578 |
| M415TIP9 | MATA415 | Substitui validação M415Tipo9 | - | lógico | 6784162 |
| MA415BUT | MATA415 | Botões na tela de orçamento | - | array | 6784273 |
| MA415COR | MATA415 | Cores de status do orçamento (com MA415LEG) | aCor | aNovCor | 6784274 |
| MA415END | MATA415 | Após encerrar inclusão/alteração/exclusão do orçamento | nTipo 0/1; nOper | .T. | 6784275 |
| MA415LEG | MATA415 | Textos da legenda do orçamento | aLegenda | aNovLeg | 6784276 |
| MA415MNU | MATA415 | Menu do orçamento antes do browse | - | Nil | 6784277 |
| MA415OPOR | MATA415 | Manipula orçamento ao alterar a oportunidade | - | - | 51249271 |
| MA415RVP | MATA415 | Altera ou inibe rentabilidade do orçamento | aRentab | aRentab | 6784278 |
| MA416COR | MATA416 | Cores do browse de baixa de orçamentos (MATA416) | aCor | aNovCor | 6784279 |
| MA416FIL | MATA415 | Filtro AdvPL na baixa de orçamentos | - | filtro | 6784280 |
| MA416MNU | MATA415 | Menu da baixa de orçamentos | - | Nil | 6784281 |
| MATA416A | MATA416 | No início da baixa de orçamentos | - | Nil | 6784305 |
| MT415AUT | MATA415 | Autoriza baixa do orçamento (A415Baixa) | - | lógico | 6784354 |
| MT415BRW | MATA415 | Filtro do browse de orçamentos | - | cFiltro | 6784355 |
| MT415CPY | MATA415 | Campos do cabeçalho na cópia do orçamento | - | aCampos | 6784356 |
| MT415EFT | MATA415 | Valida efetivação do orçamento | nOpcA | lógico | 6784357 |
| MT415EXC | MATA415 | Antes de excluir orçamento | - | .T. permite | 6784358 |
| MT415G1 | MATA415 | Após gravar inclusão do orçamento | - | nenhum | 6784359 |
| MT415PC | MATA415 | Após salvar orçamento: parcelas x compras do cliente | - | - | 695601738 |
| MT416FIM | MATA416 | Na confirmação da aprovação; valida geração | - | - | 6784360 |
| MTA416BX | MATA416 | Baixa automática: seleciona e autoriza orçamentos | cAlias | lógico | 6784394 |
| MTA416PV | MATA416 | Por item, ao montar aCols do pedido (_aCols, _aHeader) | - | Nil | 6784395 |

### Oportunidade, proposta e banco de conhecimento (FATA300/320/340/600)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| FA310BRW | FATA310 | Filtro no browse da FATA310 | array | cFiltro | 6784566 |
| FT220MNU | FATA220 | Antes do browse da rotina (menu FATA220) | - | Nil | 6784087 |
| FT230MNU | FATA230 | Antes do browse da rotina (menu FATA230) | - | Nil | 6784088 |
| FT300ABR | FATA300 | Permite ou bloqueia operações na oportunidade | - | lContinua | 6784527 |
| FT300AD2FG | FATA300 | Consulta customizada da AD2 (time de vendas) | - | - | 126718726 |
| FT300CHP | FATA300 | Fechamento de proposta comercial | - | - | 126718748 |
| FT300GRA | FATA300 | Após incluir/alterar/excluir oportunidade | oModel | Nil | 6784488 |
| FT300NPR | FATA300 | Valida incluir nova proposta pela oportunidade | - | - | 36800651 |
| FT300PV | FATA300 | Acrescenta campos SC5/SC6 ao gerar pedido da proposta | - | - | 150634843 |
| FT300TDOK | FATA300 | Valida formulário inteiro da oportunidade | - | - | 126718689 |
| FT300VLD | FATA300 | TudoOk da oportunidade de venda | - | - | 142812832 |
| FT300WKUSR | FATA300 | Desconsidera uso da ADL no FATA300 | - | - | 126718668 |
| FT320BRP | FATA320 | Botões no rodapé da programação de visitas (FATA320) | - | botões | 728655315 |
| FT320TBT | FATA320 | Botões nas tarefas da Workarea (FATA320) | Nil | aButtons | 6784559 |
| FT340BUT | FATA340 | Botões na tela do Banco de Conhecimento | - | array | 6784104 |
| FT340CHG | FATA340 | Altera nome do arquivo ao gravar no Banco de Conhecimento | cNome | cNome | 6784480 |
| FT340MNU | FATA340 | Menu do Banco de Conhecimento antes do browse | - | menu | 243656948 |
| FT340TAM | FATA340 | Limita tamanho de arquivo no Banco de Conhecimento | PARAMIXB[1] | - | 602805871 |
| FT600COL1 | FATA600 | Valida colunas de produtos da proposta (FATA600) | - | - | 172294406 |
| FT600CPG | FATA600 | Valida condição de pagamento da proposta (ADZ_CONDPG) | - | - | 126716385 |
| FT600IMP | FATA600 | Impressão customizada da proposta comercial | - | - | 254608590 |
| FT600OPCGD | FATA600 | Controla grids de produtos/acessórios da proposta | - | - | 126716326 |
| MSDOCBUT | FATA | Botões no Banco de Conhecimento | alias | aButtons | 6784315 |
| MSDOCVLD | MATXFUNC | Valida tipo de objeto no Banco de Conhecimento | cObj | lógico | 6784473 |
| MTGRVVLD | MATXFUNC | Valida inclusão no Banco de Conhecimento (Wizard) | aHeader, aCols | lógico | 6784474 |

### Contrato de parceria (FATA400)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| FT400LIN | FATA400 | Manipula itens do pedido gerado por contrato de parceria | ParamIxb[1],[2] | - | 6784113 |
| FT400Ped | FATA400 | Antes de gravar pedido por contrato de parceria | - | - | 6784116 |
| FT400TOK | FATA400 | Valida OK do contrato de parceria | - | lógico | 6784117 |
| FT400VAL | FATA400 | Define se aHeader recebe dados do pedido | cContrato, nTipo | - | 6784118 |
| FT400VCP | FATA400 | Antes da tela do contrato de parceria | nRotMnu, lNewCP | Nil | 6784537 |

### Clientes (MATA030/CRMA980) e análise CRD

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| CRD010C | MATA030 | Customiza impressão de comprovante de financiamento (SIGACRD) | - | - | 51252175 |
| CRDGRAVA | CRDA010 | Valida dados de cliente na análise de crédito (CRD) | PARAMIXB[1] | - | 73893179 |
| M030ALT | MATA030 | Valida alteração de cliente | - | variável | 6784133 |
| M030DEL | MATA030 | Antes de excluir cliente; pode abandonar | - | lógico | 6784134 |
| M030EXC | MATA030 | Após confirmar exclusão do cliente, antes de efetivar | - | nenhum | 6784135 |
| M030INC | MATA030 | Inclusão de cliente (página TDN sem versão publicada) | n/i | n/i | 6784136 |
| M030PALT | MATA030 | Após confirmar alteração do cliente (MATA030) | nOpca (0 cancela;1 ok) | lógico | 6784606 |
| M030SAO | MATN030 | Na gravação das Referências do cliente | nOpcao (3,4,5) | Nil | 6784137 |
| MA030BRW | MATA030 | Filtro do browse de clientes | - | filtro | 6784245 |
| MA030BUT | MATA030 | Botões na tela Referências do cliente | nOpcao | array de botões | 6784246 |
| MA030COR | MATA030 | Legendas na mBrowse de clientes | - | aCores | 6784247 |
| MA030DBT | MATN030 | Remove botões de Outras Ações (MATA030) | _nOpc | array de botões | 6784248 |
| MA030DBT | CRMA980 | Remove botões de Outras Ações (CRMA980) | - | - | 633077170 |
| MA030MEM | MATA030 | Define campos memo de usuário (SYP) | - | array de campos | 6784249 |
| MA030REF | MATA030 | Restringe campos das Referências do cliente | - | aCampos | 6784250 |
| MA030ROT | MATA030 | Novas rotinas no menu de clientes (página TDN sem versão publicada) | n/i | n/i | 6784251 |
| MA030TOK | MATA030 | TudoOk da inclusão/alteração de cliente | - | .T./.F. | 6784252 |
| Ma030VInc | MATA030 | Ao clicar Incluir cliente; permite ou bloqueia a tela | - | lógico | 189314699 |
| MALTCLI | MATA030 | Após gravar alterações do cliente | - | Nil | 6784303 |
| MT030INT | MATN030 | Permite alterar cliente originado por integração (A1_ORIGEM=S1) | - | lógico | 236421731 |
| VBTOK030 | MATA030 | Valida botão OK na exclusão do cliente | nOpc | lógico | 6784476 |

### Produtos, grade e consumo

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| M560SD1 | MATA560 | Altera valor somado em SJ3 (vendas mensais, SD1 posicionado) | - | nValor | 6784557 |
| M560SD2 | MATA560 | Altera valor somado em SJ3 (vendas mensais, SD2 posicionado) | - | nValor | 6784558 |
| MA560Con | MATA560 | Filtro SD2 na atualização de consumo de vendas | cCondicao | filtro | 6784555 |
| MT012MNU | - | Menu antes do browse (MATA012) | - | Nil | 6784317 |
| MTA550A | - | Antes de montar a Enchoice da grade (MATA550) | - | nenhum | 6784425 |
| MTA550E | - | Após excluir grade de produtos | - | nenhum | 6784426 |
| MTA550G | MATA550 | Após gravar grade de produtos | - | - | 6784427 |

### Tabela de preços e regras de desconto (OMSA010, FATA080)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| FT080GRV | FATA080 | Após atualizar ACO/ACP na Regra de Desconto (FATA080) | - | - | 681293438 |
| FT080RDES | FATA080 | Substitui a regra de desconto padrão (MaRgrDesc) | produto, cliente, loja, tabela | nDesconto | 6784071 |
| FT325BTNAR | MATA325 | Opção em Ações Relacionadas da Publicação de Preço | - | - | 28575160 |
| FT325EFET | MATA325 | Ao fim da efetivação da publicação de preço | - | - | 28575135 |
| MA317CANC | MATA317 | Ao fechar precificação categoria x produto (MATA317) | - | - | 42044507 |
| MA317OK | MATA317 | Após confirmar precificação categoria x produto | - | - | 42044501 |
| MTPRCVEN | OMSA010 | Preço unitário no reajuste (página TDN sem versão publicada) | n/i | n/i | 611788998 |
| OM010ATUA | OMSA010 | Define se atualiza preços dos pedidos em carteira | - | .T./.F. | 27674113 |
| OM010COL | OMSA010 | Preenche campos definidos no OM010CPO | PARAMIXB[1],[2] | conteúdo | 6784438 |
| OM010COR | OMSA010 | Altera cores do browse de tabela de preço | - | array | 185729415 |
| OM010CPO | OMSA010 | Define campos extras da DA1 | - | array de campos | 6784439 |
| OM010ESTE | OMSA010 | Define UF usada na busca de preço (cliente ou entrega) | - | - | 234455803 |
| OM010QRY | OMSA010 | Insere campos do SB1 na query dos itens | PARAMIXB[1] query | query | 6784440 |
| OM010TOK_Ponto_de_Entrada_para_valida | OMSA010 | Valida tabela de preço antes de gravar | PARAMIXB[1] | lógico | 235319968 |
| OM010VIG | OMSA010 | Valida vigência da tabela de preço | cCodTab | lógico | 6784495 |
| OM010VLD | OMSA010 | Valida reajuste de tabela de preço | aParam | lógico | 6784583 |
| OM11CLF | OMSM011 | Manipula classificação de frete (integração OMS) | - | - | 135495828 |
| OS010LCO | OMSA010 | Permite excluir linha do aCols da tabela | aHeader, linha | lDelete | 6784441 |
| OS01ACOL | OMSA010 | Altera aCols ao gerar/alterar tabela de preço | - | - | 6784568 |

### Vendedores, transportadoras, condições, moedas, produto x cliente, metas

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A091TOK | MATA091 | Valida taxas de moedas antes de gravar (MATA091) | - | lógico | 6784028 |
| FT050TOK | FATA050 | Valida Metas de Venda antes de gravar | PARAMIXB[1] | lógico | 236603241 |
| FT140EXC | FATA140 | Valida exclusão de categoria de produtos | array | vetor (doc) | 6784506 |
| M050TOK | MATA050 | Valida inclusão/alteração de transportadora | array | lógico | 6787800 |
| MA040AAL | MATA040 | Antes de abrir tela de alteração de vendedor | - | Nil | 6784253 |
| MA040BRW | MATA040 | Filtra browse de vendedores | - | cFiltro SA3 | 6784525 |
| MA040BUT | MATA040 | Botões na tela de vendedores | - | array de botões | 6784254 |
| MA040DAL | MATA040 | Após gravar alteração de vendedor | - | Nil | 6784255 |
| MA040DIN | MATA040 | Após gravar cadastro de vendedor | - | - | 6784481 |
| MA040TOK | - | TudoOk de vendedor, após validação padrão | - | lógico | 6784256 |
| MA040VLD | MATA040 | Valida inclusão/alteração/exclusão de vendedor | nOpc | lógico | 274328736 |
| MA050BUT | MATA050 | Botões na tela de transportadoras | - | array | 6784257 |
| MA050PRE | MATA050 | Antes de incluir/alterar/excluir transportadora | nOpc | lógico | 274629848 |
| MA050ROT | MATA050 | Opções de menu em transportadoras | - | aRotUser | 6784258 |
| MA050TTS | - | Dentro da transação; preenche campos da transportadora | - | Nil | 6784259 |
| MA070TOK | TMKA070 | Valida alteração de contatos (TMKA070) | lTok | lógico | 6787820 |
| MT040DEL | - | Após excluir vendedor | - | nenhum | 6784318 |
| MT040VDE | - | Complementa validação de exclusão de vendedor | - | lógico | 6784319 |
| MT091ALT | MATA091 | Na alteração de taxas de moedas (MATA091) | - | Nil | 6784323 |
| MT360DEL | MATA360 | Valida exclusão de condição de pagamento | - | lógico | 6784475 |
| MT360GRV | - | Após gravar/excluir condição de pagamento | - | Nil | 6784341 |
| MT360VLD | MATA360 | Valida dados da condição de pagamento | - | lógico | 6784342 |
| MT370ATU | MATA370 | Após atualizar amarração cliente x produto (MATA370) | - | Nil | 6784343 |
| MT370DEL | MATA370 | Valida exclusão de produto x cliente | nOpcA | lógico | 6784471 |
| MT370TOK | MATA370 | Valida inclusão/alteração de produto x cliente | 3 ou 4 | lógico | 6784469 |
| MTA040MNU | MATA040 | Opções no menu de vendedores | array | - | 6784518 |
| MTA050E | MATA050 | Valida exclusão de transportadora | - | lógico | 6784387 |
| MTA360MNU | - | Opções no menu de condição de pagamento | - | - | 329034378 |
| MTA370MNU | MATA370 | Opções no menu de produto x cliente | - | nenhum | 6784591 |

### Comissões (MATA490/530)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A490ATU | MATA490 | Após gravar comissão incluída manualmente | - | Nil | 6784048 |
| A490TDOK | MATA490 | TudoOk da manutenção de comissões | - | lógico | 6784049 |
| M530AGL | MATA530 | Após filtrar condições em fa530Processa | - | lógico | 6784513 |
| M530FIL | MATA530 | Filtra vendedores em fa530Processa | - | qualquer | 6784516 |
| M530FIM | MATA530 | Ao fim da atualização de data de pagamento de comissão | array | - | 6784463 |
| M530FIM (PCO) | MATA530 | Ao fim da integração da comissão com o PCO | - | qualquer | 6784515 |
| M530OK | MATA530 | Valida antes de confirmar atualização de pagamento de comissão | array | lógico | 6784572 |
| M530OK | MATA530 | Valida parâmetros da atualização de comissão | array | lógico | 6784602 |
| MA490ALT | MATA490 | Após alterar comissão | - | - | 58098202 |
| MA490CALT | MATA490 | Permite ou bloqueia alterar comissão | - | lógico | 236605220 |
| MA490CDEL | MATA490 | Permite ou não excluir comissão | array | lContinua | 6784503 |
| MA490DE2 | MATA490 | Antes da exclusão da comissão (A490Deleta) | - | Nil | 6784295 |
| MA490DEL | MATA490 | Após excluir SE3 | - | nenhum | 6784296 |
| MSE2530 | MATA490 | Antes de atualizar SE2 (data de pagamento de comissão) | - | nenhum | 6784316 |
| MT490BRW | MATA490 | Antes do browse (MATA490) | array | array | 6784382 |
| MT490BUT | MATA490 | Botões na EnchoiceBar de comissões | - | aButtons | 6784383 |
| MT490MNU | MATA490 | Menu antes do browse de comissões | - | Nil | 6784384 |

### NCC/NDC, notas de débito e faturas localizadas (MATA465/467/468/500/600)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A465CANC | LOCXGEN | Ação ao cancelar NCC/NDC | - | - | 42796194 |
| A468NORD | MATA468N | Ajusta ordem de gravação na geração de faturas (MATA468N) | - | - | 6784027 |
| A468NORD | MATA468N | Ajusta ordem no processamento das notas (MATA468N) | - | - | 6784045 |
| A468VNUM | MATA46x | Valida numeração escolhida para as notas (MATA468N) | aNums séries/números | lógico | 6784047 |
| LM468PED | MATA468N | Agrupamento de pedidos na geração de notas (localização) | PARAMIXB[1] | campos | 807237531 |
| M464MNU | MATA46x | Novas opções no menu antes do browse (MATA464) | - | Nil | 6784213 |
| M465BOK | MATA46x | Após TudoOk da GetDados (NCC/NDC, localizado) | - | nenhum | 6784214 |
| M465CPO | LOCXNF | Campos customizados no cabeçalho de NCC/NDE | aCposNF, nTipo | aCposNF | 6784556 |
| M465DET | MATA46x | Após cálculo de impostos internacionais (A465Calc) | - | nenhum | 6784215 |
| M465GRV | MATA46x | Antes e depois de gravar nota débito/crédito | posição, lGravou | lGrava | 6784216 |
| M465SD1 | MATA46x | Antes do padrão por item, após gravar SD1 | - | nenhum | 6784217 |
| M465SD2 | MATA46x | Antes do padrão por item, após gravar SD2 | - | nenhum | 6784218 |
| M465SE1 | MATA46x | Após gravar fatura de crédito | - | nenhum | 6784219 |
| M465SF1 | MATA46x | Após SF1, antes do SD1 (nota de entrada) | - | nenhum | 6784220 |
| M465SF2 | MATA46x | Ligado à gravação do SF2 (página TDN sem versão publicada) | n/i | n/i | 6784221 |
| M465SF3 | MATA46x | Após gravar SF1 e SD1 (nota de entrada) | - | nenhum | 6784222 |
| M465SQNF | MATA46x | Valida número da NF na validação da loja | - | array | 6784223 |
| M467BAR | MATA46x | Execução de botões do usuário (MATA467) | - | array de botões | 6784224 |
| M467CAIX | MATA46x | Banco para baixa de nota à vista (Paraguai) | - | {banco,agência,conta} | 6784225 |
| M467DESC | MATA46x | Descontos especiais por regra de negócio (MATA467) | - | array | 6784226 |
| M467DET | MATA46x | Após cálculo de impostos internacionais (A467Calc) | - | nenhum | 6784227 |
| M467FILT | MATA46x | Filtra séries do SX5 (módulo não Loja) | - | filtro | 6784228 |
| M467LOJA | MATA46x | Filtra séries do SX5 (módulo Loja) | - | filtro | 6784229 |
| M467SQNF | MATA46x | Valida número da NF (A467Loja) | - | array | 6784230 |
| M468ASER | MATA46x | Obtém série da NF no processamento (MATA468N) | - | série | 6784231 |
| M468CAIX | MATA46x | Banco para nota à vista no processamento (Paraguai) | - | array banco | 6784232 |
| M468CHGS | MATA468N | Permite alterar série na fatura automática | - | lógico | 6784233 |
| M468CONS | MATA468N | Permite seleção parcial na geração de faturas | - | lógico | 6784234 |
| M468DOCE | MATA468N | Após comprovante fiscal eletrônico no faturamento automático | lGera | nenhum | 6784553 |
| M468DVC9 | MATA468N | Marca itens na seleção parcial (MATA468N) | pedido, item, sequência | lógico | 6784492 |
| M468MARKB | MATA46x | Ao selecionar pedido em Generación de Notas | array | lógico | 6784454 |
| M468MKB | MATA46x | Filtro dos registros da nota fiscal automática | tipo da expressão | filtro SQL | 6784235 |
| M468MOED | MATA468N | Escolhe moeda do título (MATA468N) | - | - | 39682690 |
| M468PENT | MATA46x | Preenche TES de entrega futura | - | array {TES,...} | 6784544 |
| M468SD2 | MATA46x | Após gravar SD2 e movimentos (MATA468N) | array | qualquer | 6784236 |
| M468SER | MATA46x | Série da NF quando MV_FACTAUT=S (exceto Colômbia) | 0 | série | 6784237 |
| M468SQNF | MATA46x | Número da fatura (ARG/URU/PAR, MV_FACTAUT=S) | vetor | número | 6784238 |
| M469ITEM | MATA46x | Permite ou não cancelar item (MATA469) | - | lógico | 6784239 |
| M600Tp4 | MATA600 | Nota de débito multa/juros: muda operação, TES, CFOP | PARAMIXB[1] | dados do item | 1114978268 |
| M600Tp6 | MATA600 | Nota de débito antecipado: muda operação, TES, CFOP | PARAMIXB[1] | dados do item | 1121916958 |
| MA550NCI | MATA500 | Antes de gerar a NCC (MATA500) | PARAMIXB[1] | - | 45225660 |
| MT468TX_Define | MATA468N | Define taxa de moeda ao gerar fatura | PARAMIXB[1..7] | - | 212899476 |
| MT468VCT | MATA468N | Altera vencimento/valor do título (fatura automática) | aVenc | aVenc | 6784571 |

### Remitos e localizações (MATA462)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A468RMFUT | MATA462 | Carga de Remisión Futura: ajusta cabeçalho e itens | arrays pedido | array cab/itens | 6784046 |
| LOCEDIMP | MATA467N | Permite digitar valores de impostos no rodapé (localizado) | - | lógico | 6784128 |
| LOCXDREM | MATA462 | Troca descrição "Remito" (ex.: Albaran) | - | Nil | 6784129 |
| LOCXPE38 | LOCXNF | Altera duplicatas na fatura manual localizada | aDuplOri | aDuplOri | 6784570 |
| LOCXPE67 | LOCXNF | Após gerar comprovante fiscal eletrônico (localizado) | - | - | 6784554 |
| LOCXPE72 | LOCXNF | Campos do usuário no cabeçalho de fatura (localizado) | PARAMIXB[1],[2] | - | 1046837350 |
| LXDORIG | MATA465N | Após selecionar documentos originais (botão Doc. Orig.) | - | - | 6784131 |
| M462FLT | MATA462 | Filtra pedidos a remitir | expressão atual | condição | 6784209 |
| M462MARKB | MATA462 | Permite selecionar pedido para gerar remito | - | lógico | 239036743 |
| M462SER | MATA462 | Série do próximo remito (Argentina) | - | série | 6784210 |
| M462SLP | MATA462 | Tela de seleção parcial em remito automático | - | - | 36798804 |
| M462SREM | MATA462 | Número e série do remito (Argentina) | - | array | 6784211 |
| M462TSR | LOCXNF | Número/série na transferência entre filiais (remito) | - | array de 3 | 6784212 |
| M462VLIT | MATA462 | Valida item de remito (SC5 e SC9 posicionados) | - | - | 54427869 |
| MT46201 | MATA462 | Altera custo em SCN (poder de terceiros) | - | nenhum | 6784376 |
| MT46202 | MATA462 | Altera custo em SCN ao gravar remito | - | nenhum | 6784377 |
| MT46203 | MATA462 | Custo SCN em remito tipo 3 (Chile) | - | nenhum | 6784378 |
| MT46204 | MATA462 | Grava campos adicionais no remito automático | - | nenhum | 6784379 |
| MT46205 | MATA462 | Substitui pergunta "gerar Pedido de Venda?" | - | lógico | 6784380 |
| MT462MNU | MATA462 | Menu antes do browse (MATA462) | - | Nil | 6784381 |
| MTA46201 | MATA462 | Atualiza custo SCN ao gerar número de remito | - | nenhum | 6784419 |
| MTA462M | MATA462 | Filtro para novo grupo de perguntas (MATA462) | lTop | string | 6784420 |
| RMT50FIM | MATA462 | Após gravar remito de venda tipo RFN | array | - | 6784464 |
| RMTC9O02 | MATA462 | Força campos editáveis no remito de entrada | - | campos | 6784445 |

### Integrações (EAI, EDI, TOTVS Colaboração)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A410BSIT | MATI410B | Altera descrição da situação do pedido na integração EAI | ParamIxb[1..3] | cRet texto | 667356410 |
| M040OEAI | MATI040O | Campos customizados no processamento EAI de vendedores | - | - | 634617866 |
| M040OENV | MATI040O | Novas tags no JSON de envio de vendedores | - | - | 638233234 |
| MA411CLI | MATA411 | EDI de vendas: troca cliente de faturamento | PARAMIXB[1] | cliente | 239015749 |
| MA411GRV | MATA411 | EDI/Colaboração: manipula dados antes de gravar pedido | PARAMIXB[1..4] | dados | 239015843 |
| MA411LOG | MATA411 | Valida gravação do log da integração de pedido (Colaboração) | PARAMIXB[1..4] | - | 862597718 |
| MA411PRD | MATA411 | Schedule MA411JOB: converte código do produto do XML | PARAMIXB[1],[2] | produto | 268584453 |
| MT410EAI | MATA410 | Altera arrays do ExecAuto MATA410 na integração | PARAMIXB[1],[2] | arrays | 181961743 |
| MT410VAR | MATA410 | Altera arrays do ExecAuto na integração SalesOrder | PARAMIXB[1..3] | arrays | 847876695 |
| MT411EAI | MATI411 | Altera arrays do ExecAuto na integração MATI411 | PARAMIXB[1],[2] | arrays | 181963557 |
| OMSIOACT | OMSI010O | Acrescenta dados ao cabeçalho JSON de tabela de preço | PARAMIXB[1],[2] | - | 955493218 |
| OMSIOAIT | OMSI010O | Acrescenta dados aos itens JSON de tabela de preço | PARAMIXB[1],[2] | - | 955493259 |

### Portais (PGV, Portal do Cliente e do Vendedor)

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| GVBudFld | MATA415 | Acrescenta campos ao gravar orçamento via portal | PARAMIXB[1..3] | dados do ExecAuto | 709415697 |
| GVCUSVEN | Portal | Complementa filtro de clientes por vendedor (API) | - | filtro SQL | 808016212 |
| GVFINQRY | Portal | Complementa filtro de títulos a receber (API) | - | filtro SQL | 743678915 |
| GVFLDC5 | Portal | Expõe campos extras do SC5 no portal | - | aSC5 array de campos | 754944053 |
| GVFLDC6 | Portal | Expõe campos extras do SC6 no portal | - | aSC6 array de campos | 754944081 |
| GVOrdFld | MATA410 | Acrescenta dados ao pedido antes do ExecAuto do portal | PARAMIXB[1..3] | arrays do pedido | 709415592 |
| GVPCLQRY | Portal | Complementa filtro de tabelas de preço (API) | - | filtro SQL | 751240368 |
| GVPCQRY | Portal | Complementa filtro de condições de pagamento (API) | - | filtro SQL | 751240315 |
| GVPRDQRY | Portal | Filtro customizado na busca de produtos (API) | ParamIxb[1..4] | cRet condição SQL | 697253117 |
| PE033APH | PWSV033 | Adiciona HTML no catálogo de produtos do portal | cCodProd | HTML | 270102907 |
| PEC022 | PWSC020 | Campos extras nos títulos em aberto do Portal Cliente | - | campos | 715156463 |
| PEV021 | PWSV020 | Portal do Vendedor: títulos em aberto (legado) | - | Nil | 6793192 |
| PEV022 | PWSV020 | Portal do Vendedor: apresentação de títulos (legado) | - | Nil | 6793193 |
| PEV024 | PWSV020 | Portal do Vendedor: consulta títulos baixados (legado) | - | Nil | 6793194 |
| PEV025 | PWSV020 | Portal do Vendedor: detalhe do título (legado) | - | Nil | 6793195 |
| PEV025Z | PWSV020 | Portal do Vendedor: zoom de títulos baixados (legado) | - | Nil | 6793196 |
| PEV027 | PWSV020 | Portal do Vendedor: consulta notas de crédito (legado) | - | Nil | 6793197 |
| PEV028 | PWSV020 | Portal do Vendedor: zoom de nota de crédito (legado) | - | Nil | 6793198 |
| PEV029C | PWSV020 | Portal do Vendedor: ficha do vendedor (legado) | - | Nil | 6793199 |
| PEV033 | PWSV030 | Portal do Vendedor: detalhes do produto (legado) | PARAMIXB[1] 1,2 | Nil | 6793200 |
| PEV041 | PWSV040 | Portal do Vendedor: busca de pedidos (legado) | - | Nil | 6793201 |
| PEV042 | PWSV040 | Portal do Vendedor: campos após busca de pedido | - | aWebCols | 6793245 |
| PEV043 | PWSV040 | Portal do Vendedor: campos na visualização do pedido | 1 cabeçalho; 2 itens | array | 6793248 |
| PEV044 | PWSV040 | Portal do Vendedor: campos na inclusão de pedido | - | aWebCols | 6793244 |
| PEV045 | PWSV040 | Portal do Vendedor: frame de itens (legado) | - | Nil | 6793202 |
| PEV050A | PWSV050 | Portal do Vendedor: visualização de pedidos (legado) | - | Nil | 6793203 |
| PEV051 | PWSV050 | Portal do Vendedor: visualização de pedidos (legado) | - | Nil | 6793204 |
| PEV052 | PWSV050 | Portal do Vendedor: campos de resultado/busca do pedido | - | array | 6793241 |
| PEV054 | PWSV050 | Portal do Vendedor: consulta documentos de saída (legado) | - | Nil | 6793206 |
| PEV055 | PWSV050 | Portal do Vendedor: consulta títulos (legado) | - | Nil | 6793207 |
| PEV056 | PWSV050 | Portal do Vendedor: consulta títulos (legado) | - | Nil | 6793208 |
| PEV061 | Portal | Portal do Vendedor: produtos consultados (legado) | código da enchoice | Nil | 6793209 |
| PEV063 | Portal | Portal do Vendedor: tela de detalhes (legado) | código da enchoice | Nil | 6793210 |
| PEV073 | PWSV070 | Portal do Vendedor: dados do cliente (legado) | - | Nil | 6793211 |
| PEV081 | PWSV080 | Portal do Vendedor: escolha de orçamentos (legado) | - | Nil | 6793212 |
| PEV083 | PWSV080 | Portal do Vendedor: inclusão/alteração de orçamento (legado) | - | Nil | 6793213 |
| PEV084 | PWSV080 | Portal do Vendedor: campos da tela de orçamento | 1 cabeçalho; 2 itens | aWebCols | 6793250 |
| PEV085 | PWSV | Portal do Vendedor: alteração/visualização de orçamento (legado) | - | Nil | 6793214 |
| PEV101 | PWSV100 | Portal do Vendedor: escolha de comissões (legado) | - | Nil | 6793215 |
| PEV102 | PWSV100 | Portal do Vendedor: detalhes de comissões (legado) | - | Nil | 6793216 |
| PEV111 | PWSV110 | Portal do Vendedor: escolha de compromissos (legado) | - | Nil | 6793217 |
| PEV112 | Portal | Portal do Vendedor: manutenção de compromissos (legado) | código da enchoice | Nil | 6793218 |
| PEV121 | PWSV120 | Portal do Vendedor: detalhes de tarefas (legado) | - | Nil | 6793219 |
| PEV122 | Portal | Portal do Vendedor: manutenção de tarefas (legado) | código da enchoice | Nil | 6793220 |
| PEV131 | PWSV130 | Portal do Vendedor: escolha de prospects (legado) | - | Nil | 6793221 |
| PEV132 | PWSV130 | Portal do Vendedor: retorno da busca de prospects (legado) | - | aReturn | 6793222 |
| PEV133 | PWSV130 | Portal do Vendedor: campos do detalhe do prospect | cParam | aReturn | 6793243 |
| PEV141 | Portal | Portal do Vendedor: manutenção de dados cadastrais (legado) | código da enchoice | Nil | 6793223 |
| PEV151 | PWSV150 | Portal do Vendedor: escolha de oportunidades (legado) | - | Nil | 6793224 |
| PEV153 | Portal | Portal do Vendedor: manutenção de oportunidades (legado) | código da enchoice | Nil | 6793226 |
| PEV153A | PWSV150 | Portal do Vendedor: manutenção de oportunidades (legado) | - | Nil | 6793227 |
| PEV154 | Portal | Portal do Vendedor: manutenção de oportunidades (legado) | código da enchoice | Nil | 6793228 |
| PEV154A | PWSV150 | Portal do Vendedor: manutenção de oportunidades (legado) | - | Nil | 6793229 |
| PEV155 | Portal | Portal do Vendedor: manutenção de oportunidades (legado) | código da enchoice | Nil | 6793230 |
| PEV155A | PWSV150 | Portal do Vendedor: manutenção de oportunidades (legado) | - | Nil | 6793231 |
| PEV156 | Portal | Portal do Vendedor: manutenção de oportunidades (legado) | código da enchoice | Nil | 6793232 |
| PEV156A | PWSV150 | Portal do Vendedor: manutenção de oportunidades (legado) | - | Nil | 6793233 |
| PEV181 | Portal | Portal do Vendedor: consulta contatos (legado) | código da enchoice | Nil | 6793234 |
| PEV182 | PWSV180 | Portal do Vendedor: detalhes de contatos (legado) | - | Nil | 6793235 |
| PEV183 | Portal | Portal do Vendedor: detalhes de contatos (legado) | código da enchoice | Nil | 6793236 |
| PEV184 | PWSV180 | Portal do Vendedor: campos do detalhe do contato | cParam | aReturn | 6793242 |
| PEV191 | PWSV190 | Portal do Vendedor: consulta apontamentos de visita (legado) | - | Nil | 6793237 |
| PEV192 | Portal | Portal do Vendedor: inclusão de apontamento de visita (legado) | código da enchoice | Nil | 6793238 |
| PEV193 | Portal | Portal do Vendedor: inclusão de apontamento de visita (legado) | código da enchoice | Nil | 6793239 |
| PEV193A | Portal | Portal do Vendedor: inclusão de apontamento de visita (legado) | código da enchoice | Nil | 6793240 |
| PORTACESS | PWSX010 | Define portal acessado automaticamente | - | - | 270101499 |
| PORTLOGIN | PWSX010 | Captura dados do usuário no login dos portais | - | - | 58098370 |
| PWSG001 | PWSX010 | Mensagem adicional na abertura dos portais | - | texto | 270101588 |
| WSMT010B | WSMAT010 | Filtro de produtos no Web Service | nTipo, cliente, usuário | cFiltro | 6793246 |
| WSMT360 | WSMAT360 | Filtro de condições de pagamento no Web Service | cQuery | cFiltro | 6793247 |

### Contabilização

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| CTBANFS | CTBANFS | Altera query da contabilização off-line das saídas | query inicial | nova query | 6087540 |
| CTBAPED | CTBANFS | Contabilização dos itens do pedido (SC6) | cliente, loja, pedido | - | 6784552 |

### Relatórios

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| F700QRY | MATR700 | Filtro de pedidos no relatório Pedidos a Faturar | array | cWhere | 6784586 |
| MR580FIL | MATR580 | Monta filtro SF1 de devoluções a partir do SF2 (MATR580) | filtro SF2 | aFiltroSF1 | 6784442 |

### Outras rotinas e páginas soltas

| PE | Fonte | Quando é chamado | PARAMIXB / parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| IMPIBMLOG | IBM4610 | Controla log da impressora IBM4610 | cCmdDec | lógico | 6791084 |
| LocxSB3 | - | LocxSB3 (página TDN sem versão publicada) | n/i | n/i | 223164913 |
| LOGCONWZ | - | Fornece login/senha da consulta à associação comercial | - | aLogin | 6784517 |
| M115SKIP | MATA115 | Filtra NF de entrada no conhecimento de frete (MATA115) | - | lógico | 6784139 |
| M405NTTS | - | Antes da transação; altera confirmação/cancelamento (MATA405) | 1 confirmou;2 cancelou | nOpcA | 6784140 |
| M512AGRV | - | Antes de gravar manutenção (MATA512) | - | Nil | 6784240 |
| MA405MNU | - | Menu antes do browse (MATA405) | - | Nil | 6784265 |
| MA511MNU | - | Menu antes do browse (MATA511) | - | Nil | 6784297 |
| MA512MNU | - | Menu antes do browse (MATA512) | - | - | 6784298 |
| MA540MNU | - | Menu antes do browse (MATA540) | - | Nil | 6784299 |
| MAAVCRFIN (rascunho) | - | Rascunho duplicado do MAAVCRFIN (sem versão publicada) | n/i | n/i | 309038497 |
| MC090BRW | MATC090 | Filtra browse (MATC090) | array | _cFiltro | 6784547 |
| MC090MNU | - | Menu antes do browse (MATC090) | - | Nil | 6784307 |
| MT140APV | MATA140 | Altera grupo de aprovação do pré-documento (MATA140) | código do grupo | cGrupo | 6784340 |
| MT405TOK | - | TudoOk da GetDados (MATA405) | - | lógico | 6784344 |
| MT405TTS | - | Após gravar tabelas, antes de encerrar transação (MATA405) | 1,2,3 | Nil | 6784345 |
| MT700INC | MATA700 | Valida inclusão/alteração de previsão de venda | nOpc 1/2 | lógico | 6784486 |
| MTA420FI | - | Valida registro do alias do parâmetro (MATA420) | alias | lógico | 6784396 |
| MTA457MNU | - | Menu antes do browse (MATA457) | - | Nil | 6784418 |
| MTA560G | - | Após atualizar SJ3 no recálculo de custo médio | - | nenhum | 6784428 |
| MTPROCP3 | - | Processa valores exibidos em F4Poder3 (poder de terceiros) | alias SB6, lQuery | lógico | 6784432 |
| NEWJUROS | MATXFUNB | Informa dias de atraso no cálculo de juros | dBaixa, dVencto, nAtraso | nAtraso | 6784436 |
| SIGATMK0001 | TMKA090 | Criação do campo U7_ESTACAO (Call Center; não é PE) | - | - | 272703729 |

## 2. Top 30 para implantação de serviços

Seleção e cuidados são julgamento meu, sobre o que o TDN descreve. Testar cada PE no release 12.1.2510 antes de entregar.

### Pedido de venda

1. **MT410TOK** (6784353; DR: 479827791). Validar o pedido inteiro ao salvar: natureza, centro de custo, contrato, campos de serviço.
   Cuidado: roda em inclusão, alteração, cópia e exclusão. Testar `nOpc` (PARAMIXB[1]) antes de exigir campo.
2. **M410LIOK** (6784149). Validar item na troca de linha: serviço exige C6_CC, item contábil, código de serviço.
   Cuidado: ignorar linha deletada. Não fazer consulta pesada por linha.
3. **MTA410** (6784388). Validação da tela toda do pedido.
   Cuidado: sobrepõe o papel do MT410TOK. Concentrar a regra em um só.
4. **M410STTS** (6784155). Ação após gravar: log, integração, aviso. `nOper` 3=inclui, 4=altera, 5=exclui, 6=cópia, 7=devolução.
   Cuidado: filtrar `nOper`. Na exclusão, o registro já foi tratado.
5. **MT410INC / MT410ALT** (6784350 / 6784347). Gravar campos complementares depois da inclusão ou alteração.
   Cuidado: não cobrem exclusão. Usar RecLock e restaurar áreas.
6. **M410ALOK** (6784143). Bloquear alteração, exclusão ou cópia, por exemplo pedido vindo de contrato ou integração.
   Cuidado: retornar `.T.` no caminho normal, senão trava todos os pedidos.
7. **MT410ACE** (6784346). Controle por usuário para excluir, visualizar, copiar e alterar (`nOpc` 1 a 4).
   Cuidado: não substitui perfil de acesso do Configurador.
8. **A410EXC** (6784034). Impedir exclusão do pedido (`.F.`).
   Cuidado: a rotina automática também exclui. Não perguntar em tela sem testar `IsBlind()`.
9. **MT410CPY** (6784349). Limpar campos próprios na cópia: autorização, medição, número externo.
   Cuidado: sem isso a cópia leva dados do pedido antigo.
10. **MTA410I** (6784391). Gravar campo do item durante a gravação (`A410Grava`).
    Cuidado: roda por item. Sem tela e sem consulta lenta.

### Liberação e faturamento

11. **Ma440VLD** (6784532). Validar antes de liberar o pedido (`.F.` bloqueia).
    Cuidado: a liberação automática na inclusão pode seguir outro caminho. Testar os dois.
12. **M410PVNF** (6784152). Barrar o "Prep. Doc. Saída" chamado de dentro do pedido.
    Cuidado: não cobre o faturamento pelo MATA461. Repetir a regra no M460MARK.
13. **M460MARK** (6784189). Validar pedidos marcados antes de gerar notas.
    Cuidado: tratar `lInvert` (marcar todos). Usar ThisMark/ThisInv/IsMark, não C9_OK.
14. **M461ADT** (701686197). Impedir que um item do pedido seja faturado.
    Cuidado: é silencioso para o usuário. Registrar o motivo em log.
15. **M460FIL + M460QRY** (6784179 / 6784197). Filtrar a markbrowse de faturamento (filial de serviço, contrato, unidade).
    Cuidado: o TDN manda usar os dois juntos, com a mesma regra em ADVPL e SQL.
16. **M461SER / M460NUM** (46072846 / 6784193). Escolher série e número (séries de serviço, RPS).
    Cuidado: fora da transação. Com MV_TPNRNFS=3 o número exibido não é o próximo. No M461SER, `lMudouNum` indica número definido por você.
17. **SX5NOTA** (6784448; 471926355). Mostrar só as séries válidas para a filial ou o tipo de operação.
    Cuidado: retorno `.F.` em tudo deixa o usuário sem série. PE roda por série: manter leve.
18. **MTVALRPS** (6784434). Validar série e número na emissão do RPS.
    Cuidado: `.F.` cancela a emissão. Dar mensagem clara.

### Gravação do documento, financeiro e impostos

19. **M461LSF2** (6784206). Gravar campos customizados no SF2 após a gravação da nota.
    Cuidado: sem parâmetros; SF2 posicionada. Dados do pedido precisam ser buscados via SD2/SC5.
20. **MSD2460** (6787795). Levar campos do SC6/SC5 para o SD2, item a item.
    Cuidado: com MV_NFS_JOB o estoque pode ser atualizado depois (PARAMIXB[2]).
21. **SF2460I** (6784447). Complementar SF2/SD2/SE1 logo após a atualização das tabelas.
    Cuidado: está **dentro da transação**. Sem tela, sem Web Service, sem demora. Erro aqui desfaz a nota.
22. **M460FIM** (6784180). Pós-gravação: integração, e-mail, chamada externa, ajuste no SE1.
    Cuidado: **fora da transação**; falha não desfaz a nota. Via `MaNfs2Nfs`, posicionar SF2/SD2 manualmente.
23. **MT461VCT** (6784498). Alterar vencimento e valor das parcelas (data fixa de cliente, corte de contrato).
    Cuidado: manter a soma igual ao título. `aTitulo` traz PIS/COFINS; não criar regra com eles para 2027 em diante.
24. **M460COND** (6784176). Trocar a data-base da condição de pagamento (ex.: data do aceite do serviço).
    Cuidado: muda todos os vencimentos. Retornar sempre uma data.
25. **M040SE1** (6784138). Gravar campos no título após gravar as parcelas (manual ou faturamento).
    Cuidado: usar `FunName()` para saber a origem. Título vindo do faturamento e manual passam aqui.
26. **M460ISS / M460VISS / M460IREN / M460INSS** (6784187, 6784203, 6784186, 6784184). Ajustar alíquota e valores de retenção.
    Cuidado: são do cálculo legado (TES). Preferir configuração. M460ISS só roda com F4_ISS=S e F4_LFISS=S. Conferir o efeito com o Configurador de Tributos.
27. **PE01NFESEFAZ** (286021342). Mensagens (`cMensCli`, `cMensFis`), produtos, volumes no XML da NF-e antes de transmitir.
    Cuidado: devolver o array completo, na mesma ordem. Vale para NF-e; este conjunto não traz PE de XML de NFS-e.

### Exclusão da nota

28. **MS520VLD** (6784312). Impedir exclusão da nota (nota já enviada ao cliente, medição, integração).
    Cuidado: retornar `.T.` por padrão.
29. **MS520DEL / MSD2520** (6784310 / 6784314). Estornar o que você gravou (tabelas próprias, integração), antes de apagar SF2/SD2.
    Cuidado: o registro ainda existe. Não fazer RecLock concorrente nem chamada externa lenta.
30. **M521CART** (6784244). Decidir, por item excluído, se o pedido volta à carteira (`.T.`) ou fica apto a faturar.
    Cuidado: o TDN é contraditório (texto pede lógico, sintaxe diz Nil). Testar.

Esqueleto útil (meu):

```advpl
User Function XXXX()
    Local aArea := GetArea()
    Local lRet  := .T.          // padrão: não bloquear
    // regra; tela só se !IsBlind()
    RestArea(aArea)
Return lRet
```

## 3. Armadilhas gerais

### Retorno errado
- Retorno de tipo diferente do esperado causa erro em tempo de execução. O A410PVCL (6784546) exige o tipo do campo.
- PE de validação sem `Return .T.` no caminho normal bloqueia a operação para todos.
- PE de array deve devolver a estrutura inteira (PE01NFESEFAZ, MT461VCT, MTA440C5). No M460RTPD não mudar a estrutura.
- Sentido do retorno pouco intuitivo: no MA410VLD (tratar não confirmação), `.T.` encerra a operação sem gravar (479827493 e 6784272).
- Nem todo "retorno" muda valor: M460ICM (6784182) altera variáveis privadas.

### ExecAuto, job e API
- O PE também roda em rotina automática (integrações EAI, portal, MT410EAI). Sem tela, `MsgYesNo`/`Aviso` falham ou respondem errado.
- Testar `IsBlind()`. O exemplo do TDN no M415CANC (6784159) aborta o cancelamento quando não há tela.
- Usar `Help()` para erro, para o log do ExecAuto capturar a mensagem.
- Não depender de `M->` ou `aCols` sem checar se existem no caminho automático.

### Transação
- SF2460I roda dentro da transação. M460FIM, M460NUM e M461SER rodam fora. M440STTS (6784166) roda após fechar a transação.
- Dentro da transação: nada de tela, espera, HTTP ou e-mail. Trava registros e pode gerar deadlock.
- Fora da transação: erro não desfaz nada. Gravar log e permitir reprocesso.
- Quando o TDN não diz, considerar que pode estar em transação.

### Performance e concorrência
- PEs por linha ou por item (M410LIOK, MTA410I, MSD2460, M461ADT) multiplicam consultas. Carregar uma vez e guardar.
- MT410TRV (187531533) e FATTRAVSA1 (636530599) desligam lock de SA1. O TDN avisa de divergência nos saldos do cliente.
- M461TRV (127959512) desliga o lock da SB2. Só com análise.
- Filtros (M410FSQL, M460QRY, MA030BRW) precisam de campos indexados.

### Manutenção
- Sempre `GetArea()`/`RestArea()` das tabelas tocadas.
- Um único fonte por PE no RPO. Antes de criar, conferir se já existe (cliente, produto de terceiros, template).
- Há páginas duplicadas no TDN (SX5NOTA, MTA455VL, MA030DBT, MT461COR/M461COR). Ler as duas.
- Há páginas antigas (Portal do Vendedor PEV*, versões 8.11) e sem versão publicada (M030INC, M465SF2, MA030ROT, MTPRCVEN).
- MATA030 foi sucedido pelo CRMA980 (MVC). PEs `M030*`/`MA030*` podem não disparar. Validar o PE MVC (`CUSTOMERVENDOR`) no ambiente; isso não está neste conjunto do TDN.
