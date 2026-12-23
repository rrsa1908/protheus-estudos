# Resumo 03 - Integrações e ExecAuto (SIGAFAT, Protheus 12.1.2510)

Fontes: `secoes/integracoes-faturamento.md` e `secoes/rotinas-automaticas-execauto-faturamento.md` (TDN, lido em 22/12/2026). Os identificadores entre colchetes são os pageIds do TDN.

Aviso de cobertura: o TDN traz exemplos com erros de digitação e de sintaxe (citados na seção 3). Os esqueletos desta página foram escritos a partir da estrutura descrita, não copiados dos exemplos. Nenhum PIS/COFINS aparece nas duas seções; por isso não há itens marcados "pré-2027".

---

## 1. Integrações

| Integração | Sistemas envolvidos | Como funciona (mensagem única, REST, EAI, job...) | Rotinas/parâmetros/adapters | Relevância para serviços |
|---|---|---|---|---|
| Gestão de Receitas (GR) [833935460] | SIGAFAT + GR (assinaturas, intermediador de pagamento) | Vínculo do pedido de venda à assinatura pela função `GRRSetHRHInfo('SC5', C5_NUM, 'MATA410')`. Recorrência controlada por tabelas HRD, HRE, HRG e HRH. | Rotinas GRRI050 (assinatura), GRRI080 (recorrência), GRRI060 (faturas pagas). Pré-requisito: pacote acumulado de expedição contínua. | Alta para serviços com contrato recorrente e cobrança por plano. |
| Adapters EAI (framework) [652401102] | Configurador (Schedule) + EAI/ESB externo | Mensagem única (`Mensagem Única: Sim`), método assíncrono, canal EAI. Agendamento da rotina `FWEAI`, módulo 99. | Parâmetros `MV_EAIURL2` (URL do EAI de destino) e `MV_EAIWS` (`WSEAISERVICE`). Tela Schedule > Adapter EAI. Carga inicial pela tela própria. | Alta: base de todas as mensagens abaixo. |
| Adapter CustomerVendor [652401196] | MATA020/MATA030 (clientes e fornecedores) | Mensagem de envio e recebimento em XML ou JSON. Ambos os adapters (MATA020 e MATA030) devem usar o mesmo formato. | Parâmetro de formato no adapter; `MV_MVCSA1` controla gravação da AI0. Tags para SA1 e AI0. | Alta: cadastro de clientes de serviço. |
| Adapter Order [654280200] | MATA410 (pedido de venda), SC5/SC6 | Mensagem XML ou JSON. Versão recomendada 4.003 ("última homologada"). Tags: OrderId, CustomerCode, PaymentTermCode, SalesOrderItens, Quantity, UnityPrice, TypeOperation. | Ponto de entrada de recebimento `MT410EAI`. Os campos sem tag entram em AddFields (ver adiante). | Alta: pedido de venda de serviço via integrador. |
| Adapter PaymentCondition [910684123] | MATA360 (condição de pagamento, SE4/SEC) | XML ou JSON. Versão recomendada 3.000. | Adapter MATA360 no Schedule. | Média. |
| Adapter PriceListHeaderItem [953019550] | OMSA010 (tabela de preço, DA0/DA1) | XML ou JSON. Envio com pontos de entrada `OMSIOACT` (cabeçalho) e `OMSIOAIT` (itens). | Tags DA0/DA1. | Média: tabela de preço por serviço ou faixa. |
| Adapter Seller [930802001] | MATA040 (vendedor, SA3) | XML ou JSON. Pontos de entrada `M040OENV` (envio) e `M040OEAI` (recebimento). | Adapter MATA040. | Média: comissão e equipe comercial. |
| API Opportunity v1.000 BRA [1136716759] | CRM/oportunidades | Página sem conteúdo publicado (aparece só o aviso de erro do TDN). | Não há dados. | Não avaliado. |
| Campos sem tag / customizados [928069091] | Adapters acima | Campos sem tag vão para a seção "AddFields" do JSON (campos "Field" e "Content"). No envio, depende do parâmetro `MV_EAIFLDS` (4 posições, uma por rotina; 0 desliga, 1 liga). No recebimento, não precisa do parâmetro. | `MV_EAIFLDS` (tipo caractere, conteúdo inicial "0000"). | Alta para implantação: é o caminho para integrar campos customizados sem ajustar o Protheus. |
| SoftSite [389550481] | Protheus x SoftSite (sistema de pedidos) | Troca de mensagens XML para clientes, fornecedores, vendedores, transportadoras, produtos, condições (só tipos 1, 2, 4, 5 e 6), tabelas de preço, relação produto x fornecedor, saldo de estoque e pedidos. Mensagens são disparadas por inclusão, alteração ou exclusão. | Parâmetros `MV_EAIURL2`; adapters MATA030, MATA010, MATA040, MATA360, MATA050, MATA020, OMSA010, MATA225, MATA410 e MATA060. Pedidos e saldos vêm do SoftSite. | Baixa para serviços (foco em varejo/distribuição). |
| Intellector [389550492] | Protheus x Intellector (análise de crédito) | Web service. Avalia risco e calcula limite de crédito no cadastro, no pedido, no televendas e no front de loja. | `MV_TIPACRD` (1 = SIGACRD, 2 = INTELLECTOR), `MV_TOLUSUA`, `MV_TOLSENH`, `MV_TOLURL` (WSDL), `MV_TOLPOVE`, `MV_TOLPOCL`, `MV_TOLTIVE`, `MV_TOLTICL`, `MV_TOLLAYO`. | Média-alta: crédito de cliente corporativo com prazo. |
| S&OP Neogrid [389550503] | Protheus x S&OP Neogrid (planejamento de vendas e operações) | Troca de dados de vendas e produção em tempo real. Rotinas de carga inicial e exportação periódica. | Rotinas FATA800 (carga inicial) e FATA801 (exportação periódica). Parâmetros `MV_FATSOPD` (entidade da Dimensão de Demanda 1) e `MV_FATSOPP` (patch dos arquivos). | Baixa para serviços. |
| RH x Faturamento (desoneração) [389550519] | SIGAFAT + SIGAFIN + folha (desoneração) | Gera arquivo de log (DBF) com as notas de saída do período. Desde a expedição de jan/2018 usa a tabela SV5 (FATXFUN) no lugar do arquivo Ctree. | Arquivo `FAT<filial>DES<mês><ano>.DBF` na pasta SYSTEM (versões antigas). Tabela SV5 (atual). | Média: conferência de desoneração. |
| SIGAFAT x SIGADPR [389550549] | Orçamento (SIGAFAT) x Desenvolvimento de Produtos (SIGADPR) | Itens do tipo "Desenvolvimento" no orçamento aparecem em Pendências de Desenvolvimento. Efetivar gera pedido; liberar o pedido em Liberação de Pedidos; excluir orçamento com pendência pede confirmação. | Rotinas: Orçamentos, Aprovação de Venda, Pendências de Desenvolvimento, Liberação de Pedidos. Tabelas da integração no TDN. | Baixa para serviços de consultoria padrão. Útil se houver projeto sob encomenda. |
| Importador XML (IX01 a IX06) [602815719] | TOTVS Colaboração (EDI/XML de clientes) x SC5/SC6 e SD0/SDX | Job lê arquivos XML e grava na tabela CKO (controle de arquivos). Gera pedido (MATA411) e programação de entrega (MATA412). Liberado a partir da release 12.1.25. | Parâmetros `MV_IMPXML`, `MV_TCNEW`, `MV_COLEDI`, `MV_FATTSPD`, `MV_CONSBAR`, `MV_CENTFAT`, `MV_FATEDIP`, `MV_CROSFAT`. Pontos de entrada `MA411GRV`, `MA411CLI`, `MA411PRD`. Jobs `COLAUTOREAD`, `MA411JOB`, `MA412JOB`. | Média: só se o cliente enviar pedido por XML. |
| Shopify [572726402] | Protheus x Shopify (loja online) | API REST da Shopify. Produto, grade, lista de preço, estoque, cobrança (grupo) e pedidos. Pedidos e NF. | Rotinas SHPINT001 a SHPINT009; parâmetros de integração em SHPINT003; imposto EUATAX em MATA995; TES em MATA080. Tabelas A1C (log), A1K (produtos), A1L (impostos), A1M (grade). Exige `TopMemoMega=30` e `MaxStringSize=30` no appserver.ini. | Baixa: comércio eletrônico, não serviços. |

As versões em espanhol [572976203] e inglês [571529866] do Shopify repetem o mesmo conteúdo. Foram lidas só por cabeçalho e por palavras-chave, não integralmente.

### Parágrafos por integração de relevância alta

**Adapters EAI (framework) [652401102].** Todo adapter depende do Schedule do Configurador. Passos: (1) criar o Agent padrão para as empresas; (2) criar o agendamento da rotina `FWEAI` com recorrência sempre ativa; (3) cadastrar os parâmetros `MV_EAIURL2` e `MV_EAIWS`; (4) cadastrar um adapter por rotina e mensagem, com "Envia: Sim", "Recebe: Sim", método assíncrono e operação "Todas". Depois, executar a carga inicial. Confirmar que o monitor do Agent e do agendamento está iniciado. O parâmetro `MV_EAIURL2` aponta para outro EAI, não para o próprio.

**Campos sem tag e customizados [928069091].** Este é o mecanismo que evita customizar o Protheus para integrar campos extras. No envio, o campo só sai se o parâmetro `MV_EAIFLDS` estiver habilitado para a rotina. No recebimento, os campos de AddFields são gravados sem depender do parâmetro. Campos de log (`_USERLGI`, `_USERLGA`, `_USERGI`, `_USERGA`) e o UUID (`_MSUIDT`) não entram no AddFields. O exemplo do TDN mostra tipos caractere, numérico, data (AAAA-MM-DDThh:mm:ss), memo e lógico. A responsabilidade pelo conteúdo fica com o cliente.

**Adapter Order [654280200].** É a integração de pedido de venda. Pontos-chave: (a) o adapter MATA120/MATA410 deve ter o mesmo formato (XML ou JSON) que o adapter de cliente; (b) o `TypeOperation` menor que 3 vira `C6_OPER`, senão vira `C6_TES`; (c) o desconto no cabeçalho vai para `C5_DESC1` e, nos itens, para `C6_VALDESC`, conforme a versão; (d) o ponto de entrada `MT410EAI` ajusta cabeçalho e itens antes da gravação; (e) na recepção, `C5_ORIGEM` recebe "MSGEAI" (ou "LOGIX" em integração Logix), e `C5_NATUREZ` é sobrescrito por `MV_SLMNTPV` em integrações com SIGAPMS ou HIS.

**Adapter CustomerVendor [652401196].** Cliente (SA1) e fornecedor (SA2) pelo mesmo adapter. O conjunto de tags cobre código e loja, razão social, CNPJ/CPF, inscrições, SUFRAMA, segmentos de atividade (A1_SATIV1 a A1_SATIV8), tipo de frete, transportadora (exige adapter CARRIERS/MATA050), endereço, endereço de entrega, cobrança, contatos, vendedor, condição de pagamento, tabela de preço e limite de crédito. Na recepção, código e loja não são enviados na inclusão de AI0, só na alteração.

**Adapter PriceListHeaderItem [953019550] e Seller [930802001].** Seguem a mesma lógica. Tabela de preço (DA0/DA1) e vendedor (SA3) são enviados por JSON ou XML. Os pontos de entrada `OMSIOACT`, `OMSIOAIT` (tabela de preço) e `M040OENV`, `M040OEAI` (vendedor) permitem acrescentar dados customizados.

**Importador XML [602815719].** Só serve se o cliente manda pedido ou programação de entrega em XML. Os principais controles estão no campo `CKO_FLAG`: "1" indica sucesso, "0" indica que o registro será reprocessado a cada execução do schedule. Para evitar pedidos duplicados, a recorrência de `MA411JOB` e `MA412JOB` não deve ser "sempre ativa". Também não há TES inteligente no importador: a regra precisa de um ponto de entrada (`MA411GRV`). Programação de entrega não gera pedido sozinha; é preciso executar "Gerar Pedido" em Outras Ações do MATA412.

**Gestão de Receitas (GR) [833935460].** Para serviços com assinatura, o pedido recebe a assinatura por `GRRSetHRHInfo`. A recorrência e a cobrança ficam nas tabelas HRD a HRH. O pacote acumulado de expedição contínua é pré-requisito.

---

## 2. ExecAuto

Padrão geral: `MSExecAuto({|a,b,c,...| ROTINA(a,b,c,...)}, ...)`. Após a chamada, testar `lMsErroAuto`. Em caso de erro, usar `GetAutoGRLog()` para ler o log. Operações: 3 = inclusão, 4 = alteração, 5 = exclusão, 6 = cancelamento (só MATA415/MATA416, com fontes de 28/03/2025 ou posteriores).

| Rotina | Função ExecAuto | Operações | Tabelas e campos obrigatórios | Observações |
|---|---|---|---|---|
| Pedido de venda MATA410 [6784012] | `MSExecAuto({|a,b,c,d| MATA410(a,b,c,d)}, aCabec, aItens, nOpc, .F., [aItemRat])` | 3, 4, 5 | SC5: C5_NUM, C5_TIPO, C5_CLIENTE, C5_LOJACLI, C5_LOJAENT, C5_CONDPAG. SC6: C6_ITEM, C6_PRODUTO, C6_QTDVEN, C6_TES, C6_OPER. | `C6_OPER` é obrigatório em todos os itens (vazio se não usar). Regra de desconto só vale sem `C6_PRCVEN` e com `MV_REGDPRI`. Rateio por centro de custo usa AGG (aItemRat). Grade: C6_GRADE e C6_ITEMGRD. Complemento IPI/ICMS: `C5_TPCOMPL` (3 cliente, 4 fornecedor; padrão 1 vira 3 no ExecAuto). Gravação item a item; ver armadilhas. |
| Documento de saída MATA461 via MaPvlNfs [578374528] | `MaPvlNfs(aPvlNfs, cSerieNFS, ...)` (`SetFunName("MATA461")`) | Só geração | Array aPvlNfs com 14 posições por item: C9_PEDIDO, C9_ITEM, C9_SEQUEN, C9_QTDLIB, preço, C9_PRODUTO, .F., recnos de SC9, SC5, SC6, SE4, SB1, SB2 e SF4. | Gera um único documento por chamada. Para mais de um documento, chamar de novo. Bloqueio de estoque (C9_BLEST) e de crédito (C9_BLCRED) não são verificados pela função; isso fica com o desenvolvedor. Carregar `Pergunte("MT460A", .F.)`. Para GNRE, `MV_GNRENF = .T.` e as perguntas de título e GNRE em "Sim". |
| Documento de saída MANFS2NFS (MATA460, sem pedido) [570989205] | `MaNfs2Nfs(cSerOri, cNumORI, cClieFor, cLoja, cSerieNFS, ..., aDocOri, aItemOri, aSF2, lNoFiscal, bFiscalSF2, bFiscalSD2, bFatSE1, cNumNFS)` | Geração a partir de nota de origem | SF2 e SD2 montados com `dbStruct()`. Cabeçalho: F2_CLIENTE, F2_LOJA, F2_TIPO, F2_COND, F2_EMISSAO, F2_EST, F2_VALMERC. Itens: D2_COD, D2_QUANT, D2_PRCVEN, D2_TES, D2_CF, D2_LOCAL. | Com `lNoFiscal = .T.`, o cálculo fiscal usa só os campos passados. Para alterar um campo fiscal depois, usar `MaFisAlt()`. Frete: F2_FRETE ou D2_VALFRE, nunca os dois. Data de entrega F2_DTENTR obrigatória pela NT2025.002 (não enviar se frete vazio, F, D ou S). Retorno: número da NF. |
| Exclusão de pedido | Ver MATA410, operação 5 | 5 | Mesmo cabeçalho (C5_NUM e C5_CLIENTE) e os mesmos itens. | O TDN não tem página MATA521 neste conjunto. A exclusão de pedido só está documentada como operação 5 da MATA410. |
| Exclusão de nota de débito (MATA600) [1043712225] | `FwLoadModel('MATA600')` + `SetOperation(5)` | 5 | SF2 (F2_DOC, F2_SERIE, F2_CLIENTE, F2_LOJA). Vínculos via `SetJVAdt()`. | MVC, não MSExecAuto. |
| Clientes MATA030 [6784017] | Não documentada (página sem publicação) | - | Via integração: adapter CustomerVendor (SA1, AI0). | Ver seção 1. |
| Vendedores MATA040 [6787713] | `MSExecAuto({|x,y| MATA040(x,y)}, aDados, 3)` | 3 | SA3: A3_FILIAL, A3_COD, A3_NOME. | Exemplo simples de inclusão. |
| Transportadoras MATA050 [6787714] | `MSExecAuto({|x,y| MATA050(x,y)}, aDados, 3)` | 3 | SA4: A4_FILIAL, A4_COD, A4_NOME. | Exemplo simples de inclusão. |
| Condição de pagamento MATA360 [107939554] | `MSExecAuto({|x,y,z| MATA360(x,y,z)}, aDados, aItens, 3)` | 3 | SE4: E4_CODIGO, E4_TIPO, E4_COND, E4_DESCRI. SEC (itens): EC_ITEM, EC_TIPO, EC_COND, EC_RATEIO. | O exemplo usa aspas tipográficas (“ ”), que dão erro de compilação. |
| Produtos (MATA010) | Não documentado neste conjunto | - | Via integração: adapter Item (MATA010). | Ver seção 1. |
| Liberação de pedido | Não documentada neste conjunto | - | - | Só aparece como tela em Liberação de Pedidos (SIGAFAT x SIGADPR). |
| Metas de venda FATA050 [644502250] | `MSExecAuto({|a,b,c| FATA050(a,b,c)}, aCabec, aGrid, nOpcX)` | 3, 4, 5 | SCT (cabeçalho e grid na mesma tabela): CT_DOC (opcional, gerado automático), CT_DESCRI, CT_SEQUEN, CT_VEND, CT_QUANT, CT_VALOR. | Alteração pela chave da grid com LINPOS "CT_SEQUEN". |
| Regras de desconto FATA080 [570995748] | `MSExecAuto({|a,b,c| FATA080(a,b,c)}, aCabec, aItens, nOpcX, .F.)` | 3, 4, 5 | ACO (cabeçalho): ACO_CODREG, ACO_DESCRI, ACO_MOEDA, ACO_TPHORA, ACO_DATDE. ACP (itens): ACP_ITEM, ACP_CODPRO, ACP_PERDES. | Código gerado com `GetSxeNum("ACO", "ACO_CODREG")`. Na exclusão, passar array de itens vazio. |
| Regras de bonificação FATA090 [793194716] | `MSExecAuto({|a,b,c| FATA090(a,b,c)}, aCab, aItens, nOpc)` | 3, 4, 5 | ACQ (cabeçalho): ACQ_CODREG, ACQ_DESCRI, ACQ_CODPRO, ACQ_QUANT, ACQ_TPRGBN. ACR (itens): ACR_ITEM, ACR_CODPRO. | Na alteração, reenviar os itens existentes com LINPOS e AUTDELETA. |
| Bonificação financeira FATA180 [718437279] | `MSExecAuto({|a,b,c| FATA180(a,b,c)}, aCabec, aItens, nOpcX, .F.)` | 3, 4, 5 | AI1 (cabeçalho): AI1_CODBNF, AI1_DESCRI, AI1_CODCLI, AI1_LOJA. AI2 (itens): AI2_ITEM, AI2_CODPRO, AI2_VALORC, AI2_VALORB. | Regra por cliente ou grupo de clientes. |
| Apontamento de visita FATA310 [58720932] | `FATA310(aCabec, aItens, nOpcAuto)` (chamada direta) | 3, 4, 5 | AD5 (cabeçalho): AD5_VEND, AD5_DATA, AD5_SEQUEN, AD5_CODCLI, AD5_LOJA. AD6 (itens): AD6_ITEM, AD6_CODPRO, AD6_QUANT, AD6_VLUNIT, AD6_TOTAL. | Chamada direta, sem MSExecAuto, no exemplo do TDN. |
| Oportunidade FATA300 [6784013] | `MSExecAuto({|x,y| FATA300(x,y)}, 3, aCabec)` | 3, 4, 5 | AD1: AD1_NROPOR, AD1_REVISA, AD1_DESCRI, AD1_VEND, AD1_STAGE, AD1_STATUS, entre outros. | Versão do TDN anterior à 12. |
| Proposta comercial FATA600 [201720572] | `FATA600(oMdl, nOperation, aADYMaster, aADZProduto, aADZAcessor)` | 3, 4, 5 (MODEL_OPERATION) | ADY (cabeçalho): ADY_OPORTU, ADY_REVISA, ADY_DATA, ADY_ENTIDA, ADY_CODIGO, ADY_LOJA, ADY_TABELA. ADZ (itens): ADZ_PRODUT, ADZ_CONDPG, ADZ_TES, ADZ_QTDVEN. | Aceita itens de produto e de acessório. |
| Intermediadores FATA760 [593736887] | `FWLoadModel('FATA760')` + `SetValue` + `VldData` + `CommitData` (MVC) | Insert, update, delete | A1U: A1U_CODIGO, A1U_NOME, A1U_CGC. | Modelo MVC com `oModel:Destroy()` no fim. |
| Previsão de vendas MATA700 [58098159] | `MATA700(aDados, nOpc)` (chamada direta) | 3, 4, 5 | SC4: C4_PRODUTO, C4_LOCAL, C4_DOC, C4_QUANT, C4_VALOR, C4_DATA, C4_OBS. | Alteração exige a mesma data da inclusão. Exclusão usa produto e data. |
| Orçamento MATA415 [58720477] | `MATA415(aCabec, aItens, nOpc)` (chamada direta) | 3, 4, 5, 6 | SCJ: CJ_NUM, CJ_CLIENTE, CJ_LOJACLI, CJ_LOJAENT, CJ_CONDPAG. SCK: CK_ITEM, CK_PRODUTO, CK_QTDVEN, CK_PRCVEN, CK_TES. | Cancelamento (6) exige MATA415 e MATA416 de 28/03/2025 ou posterior. |
| Aprovação e cancelamento de orçamento MATA416 [61934540] | `MATA416(aCabec, aItens, nOpc)` (chamada direta) | 4 (baixa), 6 (cancelar) | SCJ, SCK. | Opção 4 efetiva a venda. Opção 6 cancela. |
| Comissão MATA490 [185729712] | `MSExecAuto({|x,y| Mata490(x,y)}, aAuto, nOpc)` | 3, 4, 5 | SE3: E3_VEND, E3_NUM, E3_EMISSAO, E3_SERIE, E3_CODCLI, E3_LOJA, E3_BASE, E3_PORC, E3_PREFIXO, E3_PARCELA, E3_TIPO, E3_PEDIDO, E3_VENCTO, E3_MOEDA. | Alteração e exclusão buscam o registro pelo índice 3 (SE3). |
| Nota de débito/crédito MATA465N [6784014] | `MSExecAuto({|x,y,z| Mata465n(x,y,z)}, aCab, aItens, 3)` | 3 | SF2: F2_CLIENTE, F2_LOJA, F2_SERIE, F2_DOC, F2_COND, F2_EMISSAO, F2_TIPO, F2_ESPECIE. SD2: D2_COD, D2_QUANT, D2_PRCVEN, D2_TOTAL, D2_TES, D2_UM. | Versão Protheus 10. Ver nota de débito MATA600 para a versão 12. |
| Nota de débito MATA600 [1043712225] | `FwLoadModel('MATA600')` (MVC) + `A600IniObj(jFld600)` + `SetJVAdt()` | 3 (inclusão), 5 (exclusão) | Cabeçalho: F2_TPCOMPL, F2_CLIENTE, F2_LOJA, F2_COND, F2_CODA1U. Itens: D2_ITEM, D2_COD, D2_PRCVEN, D2_TES, D2_CF, D2_LOCAL. | Parâmetros `MV_NDSERIE`, `MV_NDTES`, `MV_NDOPER`, `MV_NDCFOP` (lidos com `RetParam`). Vínculo com nota (SD2), item, título RA (FK7_IDDOC) ou entrada. Alguns parâmetros entram pela expedição de nov/2026. |
| Vínculo nota de débito x remessa (VincNFND) [1102933597] | `MSExecAuto({|a,b,c,d,e,f| VincNFND(a,b,c,d,e,f)}, cDocNF, cSerieNF, cCliente, cLoja, aUpdDKN, lAuto)` | Gravar (1) e deletar (2) em DKN | DKN: nAction, cDocND, cSerieND, cCliND, cLojND. | Nota de débito de pagamento antecipado sem RA. |
| Tabela de preço OMSA010 [95617527] e DT_Execauto_Tabela_de_Preço [242388201] | `MSExecAuto({|x,y,z| OMSA010(x,y,z)}, aCab, aItens, nOpc)` | 3, 4, 5 | DA0: DA0_CODTAB, DA0_DESCRI, DA0_DATDE, DA0_HORADE, DA0_TPHORA, DA0_ATIVO. DA1: DA1_ITEM, DA1_CODPRO, DA1_PRCVEN. | Alteração de item usa `LINPOS` com `DA1_ITEM` e `AUTDELETA`. Sem `LINPOS`, o item existente é sobreposto. |
| Contabilização offline CTBANFS [64652460] | `CTBANFS(aParam)` | Processo | Parâmetros de contabilização (aglutina, por NF, período, data inicial e final, filiais). | Usa `PREPARE ENVIRONMENT` e `RESET ENVIRONMENT` no exemplo. |
| Reserva de estoque A430Reserv [6087454] | `A430Reserv(aOPERACAO, cNUMERO, cPRODUTO, cLOCAL, nQUANT, aLOTE, aHEADER, aCOLS, nQUANTELIM)` | 1 (inclui), 2 (altera), 3 (exclui) | SC0: C0_NUM, C0_PRODUTO, C0_LOCAL, C0_QUANT, C0_TIPO, C0_DOCRES, C0_SOLICIT, C0_FILIAL. | Função, não rotina tradicional. Usa `aHeader` e `aCols` só para campos extras. |

### Esqueletos (escritos por mim, curtos)

**Pedido de venda (MATA410), inclusão.**
```advpl
Private lMsErroAuto := .F.
aCab := {{"C5_NUM", cNum, Nil}, {"C5_TIPO", "N", Nil}, {"C5_CLIENTE", cCli, Nil},;
         {"C5_LOJACLI", cLoja, Nil}, {"C5_LOJAENT", cLoja, Nil}, {"C5_CONDPAG", cCond, Nil}}
aItem := {{{"C6_ITEM", "01", Nil}, {"C6_PRODUTO", cProd, Nil}, {"C6_QTDVEN", 1, Nil},;
           {"C6_OPER", "", Nil}, {"C6_TES", cTES, Nil}}}   // C6_OPER obrigatório, mesmo vazio
MSExecAuto({|a, b, c, d| MATA410(a, b, c, d)}, aCab, aItem, 3, .F.)
If lMsErroAuto
    aLog := GetAutoGRLog()   // ler o log e tratar
EndIf
```
Alteração (4) e exclusão (5) seguem o mesmo padrão: o cabeçalho traz C5_NUM, e os itens usam `LINPOS`/`AUTDELETA` na alteração.

**Documento de saída a partir de itens liberados (MaPvlNfs / MATA461).**
```advpl
Pergunte("MT460A", .F.)
SetFunName("MATA461")
aPvl := {}
While !SC6->(Eof()) .And. SC6->C6_NUM == cPedido    // por SC9 liberado
    // Monta 14 posições: C9_PEDIDO, C9_ITEM, C9_SEQUEN, C9_QTDLIB, preço, C9_PRODUTO,
    // .F., recnos de SC9, SC5, SC6, SE4, SB1, SB2 e SF4
    // Valide C9_BLEST e C9_BLCRED antes de incluir: a função não valida
    SC6->(DbSkip())
EndDo
cDoc := MaPvlNfs(aPvl, cSerie, .F., .F., .F., .T., .F., 0, 0, .T., .F., "", {||}, {||}, {||}, {|| .T.}, dDataBase, .F.)
```

**Documento de saída a partir de nota de origem (MaNfs2Nfs).**
```advpl
aCabs := {}   // montar com dbStruct() de SF2: 1 posição por campo, tipo vazio/zero
aItens := {}  // idem para SD2; preencher F2_FRETE ou D2_VALFRE, nunca os dois
cNF := MaNfs2Nfs("", "", cCliente, cLoja, cSerie, ;
                 NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, NIL, ; // 6 a 18
                 aDocOri, aItens, aCabs, .F.)   // 19 a 22: lNoFiscal = .F.
```

**Cliente, produto, liberação.** Não há esqueleto: a página MATA030 não está publicada no TDN e MATA010 e liberação de pedido não estão neste conjunto.

---

## 3. Armadilhas e cuidados citados

- **Gravação parcial do pedido (MATA410) [6784012].** A rotina grava o cabeçalho com lock e depois grava os itens um a um. Se um item não conseguir lock (por exemplo, SB2 em uso), ele não é gravado, mas os anteriores ficam. O pedido pode ficar parcial. Para tudo ou nada em alta concorrência, o processo pode travar a SB2 antes da chamada.
- **C6_OPER obrigatório em todos os itens [6784012].** Sem o campo, a operação usa o padrão do produto. O TDN pede o campo explícito, mesmo vazio.
- **Desconto.** A regra de desconto só entra se o item não trouxer `C6_PRCVEN`. Também depende de `MV_REGDPRI`.
- **MaPvlNfs não valida bloqueios [578374528].** Estoque (C9_BLEST) e crédito (C9_BLCRED) ficam com o desenvolvedor. Gera um documento por chamada. Para GNRE, `MV_GNRENF` precisa estar em .T.
- **Frete em MaNfs2Nfs [570989205].** F2_FRETE ou D2_VALFRE, nunca os dois. F2_DTENTR (NT2025.002): não enviar se o frete for vazio, F, D ou S.
- **Fiscal em MaNfs2Nfs.** Com lNoFiscal .T., os valores enviados são usados como estão. Para mudar campo fiscal depois, usar `MaFisAlt()`.
- **Dedupe no Importador XML [602828088].** Nunca deixar MA411JOB e MA412JOB "sempre ativos": geram pedidos duplicados quando se sobrepõem.
- **TES inteligente.** Não é tratado no Importador XML (usar MA411GRV). Na nota de débito (MATA600), com TES inteligente, enviar só D2_OPER, sem D2_TES e D2_CF.
- **Campos customizados no EAI.** Sem `MV_EAIFLDS` habilitado, o envio não leva AddFields. Log e UUID não entram no AddFields.
- **Versão do adapter Order.** Usar 4.003, a última homologada para XML ou JSON.
- **Cliente e produto no EAI.** Para ler CustomerInternalId, o adapter CUSTOMERVENDOR precisa existir. Para ler ItemInternalId, o adapter ITEM (MATA010) precisa existir.
- **Tamanho de mensagem do Shopify [572726402].** Sem `TopMemoMega=30` e `MaxStringSize=30`, o appserver dá erro "String size overflow".
- **Exemplos do TDN com erro.** Vários exemplos não compilam ou não rodam como estão:
  - FATA050 (alteração): usa `cB1Cod` e `cLogErro` sem declarar; mensagem com aspas faltando.
  - FATA090: `MSExecAuto` com quatro parâmetros no bloco e só três repassados.
  - FATA180 (exclusão): usa `cCodReg`, que não existe no escopo.
  - FATA310: tem "SA1→A1_COD" (seta Unicode).
  - MATA360: aspas tipográficas.
  - MATA415: chamada direta à função, sem MSExecAuto; exemplo de 11.8 em OMSA010 com `\{` e `{|` malformados.
  - MATA410 exclusão: usa `MSExecAuto` com três parâmetros e o bloco com três.
  - Versões antigas (Protheus 7.10, 10 e 11.8) misturadas com a 12 na mesma página.
  Use o exemplo só como guia de estrutura.
- **Pontos de entrada de recebimento.** `MT410EAI` (pedido), `M040OEAI` (vendedor), `OMSIOACT` e `OMSIOAIT` (tabela de preço).
- **Relação entre filial e tabelas.** Vários exemplos usam `PREPARE ENVIRONMENT` com filial `"D MG 01"` e empresa `"T1"`. Adaptar à empresa e filial reais do ambiente.

---

## 4. Páginas lidas

Integrações (`secoes/integracoes-faturamento.md`):

- [514427903] Integrações - Faturamento - P12 (índice)
- [602815719] Importador XML - Guia de Referência - Faturamento - P12
- [833935460] Integração com Gestão de Receitas (GR)
- [652401102] Integração de Adapters EAI
- [571529774] Integração Faturamento Protheus con SHOPIFY (SIGAFAT) - Estados Unidos (página vazia)
- [389550481] Integração Microsiga Protheus com SoftSite (SIGAFAT)
- [389550492] Integração Microsiga Protheus e Intellector (SIGAFAT)
- [389550503] Integração Microsiga Protheus x S&OP (SIGAFAT)
- [389550519] Integração RH com Faturamento (SIGAFAT)
- [389550549] Integração SIGAFAT x SIGADPR (SIGAFAT)
- [602815825] IX01 - Dicionários - Faturamento - P12
- [602817222] IX02 - Pontos de Entrada - Faturamento - P12
- [602818275] IX03 - Parâmetros - Faturamento - P12
- [602825692] IX04 - Lista de Documentos - Faturamento - P12
- [602825775] IX05 - Informações Técnicas (Tabelas/Rotinas) - Faturamento - P12
- [602828088] IX06 - FAQ Importador XML - Faturamento - P12
- [652401196] Adapter EAI - CustomerVendor (lido: visão geral, configuração, JSON de envio e recebimento, tags; a tabela de tags foi lida por palavras-chave)
- [654280200] Adapter EAI - Order (lido: visão geral, configuração, tags de cabeçalho e itens por palavras-chave; exemplos JSON só por cabeçalho)
- [910684123] Adapter EAI - PaymentCondition (lido por seções; exemplos JSON não lidos linha a linha)
- [953019550] Adapter EAI - PriceListHeaderItem (lido por seções)
- [930802001] Adapter EAI - Seller (lido por seções)
- [1136716759] API Opportunity v1.000 BRA (página sem conteúdo publicado)
- [928069091] Integração - Processamento de campos sem tag e/ou customizados (lido integralmente)
- [572726402] Integração Shopify (SIGAFAT) (lido por seções e palavras-chave)
- [572976203] Integración Shopify (SIGAFAT) - Versión español (só palavras-chave)
- [571529866] Integration Shopify (SIGAFAT) - Version Ingles (só palavras-chave)
- [389550483] Tabelas - Integração Protheus com SoftSite (SIGAFAT) (tabela de tipos, pouco conteúdo)
- [389550550], [389550552], [389550554] Fluxos de atividades, sequência e entidade-relacionamento (SIGAFAT): só títulos no TDN
- [389553507] Tabelas - Integração SIGAFAT x SIGADPR (SIGAFAT): só título

ExecAuto (`secoes/rotinas-automaticas-execauto-faturamento.md`):

- [571003237] Rotinas Automáticas (ExecAuto) - Faturamento - P12 (índice)
- [574898103] 001. Exemplos de Execautos para popular bases no suporte (página sem conteúdo publicado)
- [6087454] A430Reserv
- [64652460] CTBANFS - Contabilização Offline dos Documentos Fiscais de Saída (ExecAuto)
- [242388201] DT_Execauto_Tabela_de_Preço
- [6784013] Execauto FATA300 - Oportunidade de vendas
- [644502250] FATA050 - Metas de Venda (ExecAuto)
- [570995748] FATA080 - Regras de Desconto (ExecAuto)
- [793194716] FATA090 - Regras de Bonificação (ExecAuto)
- [718437279] FATA180 - Regras de Bonificação Financeira (ExecAuto)
- [58720932] FATA310 - Apontamentos da Visita (ExecAuto)
- [201720572] FATA600 - Proposta Comercial (ExecAuto) (lido até os parâmetros; o exemplo final não foi lido por inteiro)
- [593736887] FATA760 - Intermediadores (ExecAuto - MVC)
- [570989205] MANFS2NFS - Geração automática de Documento Fiscal de Saída
- [578374528] MAPVLNFS - Geração de Documento de Saída a partir de itens do Pedido de Venda
- [6784014] Mata465n - Nota de Debito e Credito ao Cliente
- [6784017] MATA030 - Cadastro de Clientes ExecAuto (página sem conteúdo publicado)
- [6787713] MATA040 - Rotina automática de Vendedores
- [6787714] MATA050 - Rotina automática de Transportadora
- [107939554] MATA360 - Condição de Pagamento (ExecAuto)
- [6784012] MATA410 - Geração automática de Pedido de Vendas ExecAuto
- [58720477] MATA415 - Orçamentos (ExecAuto)
- [61934540] MATA416 - Aprovação Automática e Cancelamento de Orçamentos (ExecAuto)
- [185729712] MATA490 - Comissão de Vendas (ExecAuto)
- [58098159] MATA700 - Previsão de Vendas (ExecAuto)
- [1043712225] Notas de Débito (MATA600) - ExecAuto
- [95617527] OMSA010 - Tabela de Preços (ExecAuto)
- [1102933597] VincNFND - Vínculo Nota de Débito de Pagamento Antecipado com Documento de Saída de Remessa

Não encontradas no conjunto (fora do escopo deste resumo): MATA521 (exclusão de documento), MATA010 (produto), liberação de pedido (MALIBDNF/MaLibDoFat), MATA030 (sem conteúdo publicado).
