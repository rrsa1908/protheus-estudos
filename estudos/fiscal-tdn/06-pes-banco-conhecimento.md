# Fiscal (SIGAFIS): pontos de entrada e Banco de Conhecimento (TDN P12)

Fonte: TDN, lido em 23/12/2026 (arquivos locais). Nada foi testado em ambiente.

## 0. Como ler

- PE: 224 páginas (1 índice, 220 PEs, 3 rascunhos sem conteúdo: EDIMTMAN, MAFISRUR, SPDPISIC/C110).
- Banco de Conhecimento (BC): 237 páginas, 11 sem conteúdo publicado.
- "⚠️ pré-2027" = só PIS/COFINS. Não usar para fatos geradores a partir de 01/01/2027.
- "n/i" = a página não informa. Rotina marcada com "*" = deduzida do nome ou do contexto.
- **Nenhuma página de PE ou BC desta carga trata de CBS ou IBS.** Para a reforma, o caminho é o Configurador de Tributos (FISA170).
- **Aviso no BC (pageId 191466487, 185754652, 61932639):** os campos de escrituração da TES (SF4) serão descontinuados a partir da 12.1.2610 (12.1.2510 para clientes novos). Cálculo e escrituração passam a ser só pelo FISA170.

## 1. Catálogo de pontos de entrada

Colunas: PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId.

### 1.1 Nota Fiscal Manual (MATA920/MATA910), acertos e complementos

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A920SE1ADC | MATA920 | Monta colunas da aba Duplicatas | alias SE1 | array: títulos, tamanhos, conteúdos, campos | 706122190 |
| M920FIL | MATA920 | Filtro do browse | n/i | expressão SQL | 706122170 |
| MA920AQISS | MATA920 | Título diz liberar D2_ALIQISS; corpo trata alíquota Funrural (contraditório) | 8 posições: TES, produto, C/F, E/S, código, loja, pessoa, alíq. rural | texto: nova alíquota; exemplo: lógico | 655865686 |
| MA920BUT | MATA920 | Botões da consulta | n/i | array de botões | 723310244 |
| MA920MNU | MATA920 | Antes de abrir a tela (menu) | altera aRotina | n/i | 706123778 |
| MA920SD2 | MATA920 | Campos extras no grid de itens | n/i | n/i | 706122373 |
| MT100TOK | MATA920 (A920Tudok) | Confirma inclusão da NF manual de saída | n/i | lógico (.F. impede) | 773516032 |
| MT920F11 | MATA920 | Tecla F11 na inclusão | oGetDados (referência) | não há | 706123715 |
| MT920IT | MATA920 | Gravação dos itens, antes dos tributos na SD2 | não há | não há | 705435169 |
| MT920LOK | MATA920 | Valida cada linha | n/i | lógico | 655873444 |
| MT920PN | MATA920 | Manipula variáveis Private do cabeçalho; compilado, suprime a tela | não há | não há | 706123748 |
| MT920TOK | MATA920 | Valida a exclusão da NF manual de saída | n/i | lógico | 706121037 |
| MTA920C | MATA920 | Gravação do cabeçalho, antes dos tributos na SF2 | não há | não há | 706117640 |
| MTA920E | MATA920 | Antes de confirmar a exclusão | não há | não há | 706122734 |
| MTA920I | MATA920 | Fim da gravação (SF2, SD2, SF3, SFT), antes do commit | não há | não há | 706117958 |
| MTA920L | MATA920 | Na gravação da SF3, já posicionada | não há | não há | 706118883 |
| MAT910OK | MATA910 | Valida cabeçalho da NF manual de entrada | data emissão, tipo, número, espécie, fornecedor, loja | lógico* | 656048575 |
| MA910BUT | MATA910 | Botões da consulta/outras ações | n/i | array de botões | 656048795 |
| MT910LOK | MATA910 | Valida item (texto cita exclusão) | n/i | lógico | 655861142 |
| MT910MNU | MATA910 | Menu | aRotina | n/i | 655856386 |
| MTA910E | MATA910 | Antes de excluir NF manual de entrada | não há | sem retorno | 655860906 |
| MTA910I | MATA910 (a910Grava) | Após gravar a NF de entrada | n/i | n/i | 655863710 |
| MT103BCLA | MATA103 | Bloqueia/libera campos dos itens na classificação | n/i | n/i | 656048668 |
| MA900DEL | MATA900 (acertos) | Valida exclusão de NF no acerto | n/i | n/i | 642640395 |
| MA900MNU | MATA900 | Menu | aRotina | n/i | 642639156 |
| MA900TOK | MATA900 | Valida cabeçalho do acerto de livros | 1 inclusão, 2 alteração | lógico | 642636934 |
| M926VlCpNF | MATA926 | Novas validações nos complementos | campo, validação padrão | nova validação | 642843015 |
| MT926CD5 | MATA926* | Campos automáticos na CD5 (importação) | aCab (não alterar) | array com todos os campos de aCab + novos | 642845271 |
| MATUCOMP | Faturamento, Compras, Fiscal | Após gravar NF, ajusta complementos | chave da NF | n/i | 642645988 |
| CONAUXNF | Consulta de NF* | Consulta dados não exibidos | alias SF1/SF2 | não há | 655881630 |
| MTVALNF | Digitação de NF* | Verifica se a NF foi cancelada | alias, filial, doc, série, cli/for, loja | lógico | 655879184 |

### 1.2 Motor fiscal (MATXFIS), impostos e livros

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| MAEXCEFISC | MATXFIS (MaExcecao) | Reescreve aExcecao (ICMS, ISS, IPI, PIS/COFINS, redução) | aExcecao e contexto do documento | array com 33 posições ou mais | 642844320 |
| MFISEXCE | MATXFIS | Confirma se a exceção fiscal se aplica | alias, recno | lógico | 642843171 |
| XFISLF | MATXFIS | Altera referências fiscais (usar MaFisLoad) | vetor PARAMIXB | n/i | 655881168 |
| XFCD2SFT | Gravação dos livros | Após gravar toda a CD2 do documento | não há (controlar posição) | não há | 706120071 |
| MAFISOBS | Livros Fiscais | Muda a observação do livro | observação; NF/série de origem | texto | 655857370 |
| MAFISBIR | MATXFIS | Calcula ou não a base de IR | TES, produto, C/F, E/S, código, loja | lógico | 655864397 |
| MACALIRRF | MATXFIS | Filtro da soma mensal de entradas para IR | filtro atual | filtro adicional | 655862069 |
| MAVLDIMP | MATA103 (MaFisEditCell) | Edição de imposto na aba Impostos | imposto, base, valor, célula, novo valor | lógico | 656048427 |
| MFISIMP | MATA103 | Valida inclusão manual de imposto no rodapé | imposto, base digitada etc. | lógico | 655864588 |
| VISUIMP | Entrada | Desabilita digitação manual de impostos | n/i | n/i | 656048724 |
| FISTMOV | FISXFUN (FisChkDt) | Substitui a validação da data limite fiscal | data validada | lógico | 569503933 |
| MTMODNOT | aModNot | Modelo para espécie fora da lista oficial | espécie | código de 2 dígitos | 655876036 |
| MTRETMOD | Fiscal | Código para espécie fora da lista | espécie | código de 2 dígitos | 655877184 |
| MT930SF3 | MATA930 (reprocessamento) | Após atualizar SF3; só SF3 posicionada | nenhum | nenhum | 701692661 |
| MTA930F1 | MATA930 | Filtro extra nas entradas | alias SF1 | condição para NÃO reprocessar | 701692746 |
| MTA930F2 | MATA930 | Filtro extra nas saídas | alias SF2 | condição para NÃO reprocessar | 702349692 |
| MACALCICMS | MATXFIS (reprocessamento) | Após base e valor do ICMS | operação, item, base, alíquota, valor | array base, alíquota, valor | 655864877 |
| MACSOLICMS | MATXFIS | Ajusta ICMS-ST | operação, item, base, alíquota, valor | alíquota, base, valor | 655864641 |
| MaCalcIPI | MATXFIS | Ajusta IPI | item, produto, TES, C/F, código, loja, E/S | calcula S/N, alíquota, base | 561064966 |
| MaCalcPIS ⚠️ pré-2027 | MATXFIS | Ajusta PIS | idem IPI | calcula S/N, alíquota, base | 561065040 |
| MaCalcCOF ⚠️ pré-2027 | MATXFIS | Ajusta COFINS | idem IPI | calcula S/N, alíquota, base | 561065089 |
| MaCPISApu ⚠️ pré-2027 | MATXFIS | PIS apuração (PS2) | item, produto, TES, participante | n/i | 573525816 |
| MaCCOFApu ⚠️ pré-2027 | MATXFIS | COFINS apuração (CF2) | idem | n/i | 573524362 |
| MaPisDif ⚠️ pré-2027 | MATXFIS | PIS com alíquota diferenciada | item, alíquota | S/N e alíquota | 655859321 |
| MaCofDif ⚠️ pré-2027 | MATXFIS | COFINS com alíquota diferenciada | item, alíquota | S/N e alíquota | 655858972 |
| MACSTPICO ⚠️ pré-2027 | Emissão de NF | Altera CST PIS/COFINS | item, produto, TES, C/F, cli/for, loja | array com os 2 CST | 655859968 |
| PAUTICMS | MATXFIS* | Altera valor de pauta | alias, campo, pauta | array de 2 posições | 655862303 |
| MAZVSTDF | MATXFIS* | ST/DIFAL/FECOP menor que R$ 1 no Ceará | UF, ST, DIFAL, itens, FECOP | sem retorno (altera aNFItem) | 655881921 |
| MAFISRASTRO | MATA410, MATA461, MATXFIS | Indica rastro por lote único (IVA ajustado) | não há | lógico | 655880253 |
| MAVLDCQry | IMPXFIS | Altera WHERE de CDV/CDA (cBenef) | query, CST, CFOP, produto, grupos, cli/for | WHERE | 543067169 |

### 1.3 TES, TES inteligente e exceção fiscal

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| MA080BUT | MATA080 | Botões do cadastro de TES | opção* | array de botões | 702349779 |
| MA080MNU | MATA080 | Menu da TES | aRotina | aRotina | 525029733 |
| MA080VLD | MATA080 | Valida antes de gravar a TES | n/i | lógico* | 702349417 |
| MA081VLD | MATA080/081 (localizados) | Valida TES com impostos variáveis | n/i | n/i | 701693102 |
| MT080EXC | MATA080 | Após excluir TES (MV_GERIMPV = N) | n/i | n/i | 701693152 |
| MT081EXC | MATA080 | Após excluir TES (MV_GERIMPV = S) | n/i | n/i | 701692552 |
| MT080GRV | MATA080 | Após gravar a TES, na transação | n/i | n/i | 701692370 |
| MT080MEM | MATA080 | Declara campos memo virtuais | não há | array chave/memo | 642641231 |
| MT089CD | TES inteligente | Muda blocos de seleção/desempate; desliga o desempate padrão | blocos, ordenação, regra, tabela, operação | array de blocos | 702350420 |
| MT089TES | TES inteligente | Troca a query que busca a TES (focado no Sigaloja) | documento, operação, cli/for, loja, produto | query | 658234488 |
| MT089DEL | TES inteligente | Valida exclusão | não há | lógico | 702350648 |
| MT089TOK | TES inteligente | Valida inclusão/alteração | 3 ou 4 | lógico | 702350536 |
| MT089UNC | TES inteligente | Muda a chave única da SFM | chave | nova chave | 701692337 |
| MT540VLD | MATA540 | Valida exceção fiscal | 1/2, aCols | lógico | 642645862 |
| MT540EXC | MATA540 | Após excluir exceção (replicar filiais) | grupo, aHeader, aCols | lógico* | 642842823 |

### 1.4 ISS, RPS e NFS-e

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A954VCTO | Apuração ISS (MATA954*) | Vencimento do título gerado | data | nova data | 642633323 |
| MT914DED | MATR914 | Total das deduções no livro modelo 3 (informativo) | não há | valor numérico | 642645321 |
| MT914RET | MATR914 | Substitui total de ISS retido do livro | não há | array valor, alíquota, base | 642643692 |
| MT914MNU | MATA914 (AIDF)* | Menu | aRotina | n/i | 672569423 |
| MTDESCRNFE | MATA916, MATR968 | Descrição do serviço no RPS (até 999 caracteres) | RPS, série, cliente, loja | texto | 698287072 |
| MTIMPRPS | MATA916, MATR968 | Decide se imprime o RPS | doc, série, cli/for, loja | lógico | 698288864 |
| MTOBSNFE | RPS | "Outras informações" só na impressão (até 600) | RPS, série, cliente, loja | texto | 655875064 |
| MTGRAVNFE | MATA916 | Após gravar cada arquivo .DOC do RPS | diretório, arquivo | Nil | 698287760 |
| MT916MNU | MATA916 | Menu | aRotina | n/i | 698286621 |
| MTIMPNFE | MATA915 (retorno da prefeitura) | A cada NFS-e importada; SF2/SF3 posicionadas | não há | Nil | 698288301 |
| MT950TAG | MATA950 (instrução normativa) | Altera descrição do serviço no XML | produto, descrição, tag final | texto | 702823821 |
| ISVITOBS | ISISS Vitória/ES | Observação dos RPS no arquivo | n/i | texto | 702824759 |
| DMSSAL01 | DMS Salvador | Tipo da NF no arquivo | n/i | texto | 702823119 |

### 1.5 Apuração ICMS/IPI, guias (GNRE) e títulos

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A952CONT | MATA952 (IPI) | Após confirmar a apuração | array código, descrição, valor, subcódigo, GNRE | n/i | 642645833 |
| A953CONT | MATA953 (ICMS) | Após confirmar a apuração | mesmas 5 colunas | Nil | 655879412 |
| MGETAPUR | Apuração IPI | Linhas 004, 005, 010 e 012 | código, array | array alterado | 642644520 |
| APURICM | Apuração ICMS | Troca o CFOP apresentado | CFOP | CFOP | 655869655 |
| GIASCDEB | Apuração ICMS | Uma linha de ajuste abaixo da 002 | n/i | n/i | 655880746 |
| GDEBESP | MATA953 | Separa títulos/guias do mesmo ajuste | linha, descrição, valor, código | array código/valor (ou vazio) | 518474472 |
| PROCAPUR | FISXAPUR | Bloqueia reprocessar/excluir apuração | ano, mês | .T. bloqueia | 655858296 |
| APURF6OK | Guia na apuração ICMS | Botão confirmar; SF6 posicionada | não há | lógico | 655882905 |
| APURF6CAN | GNRE | Ao escolher cancelar a guia | não há | .T. cancela | 655882500 |
| INFOGNRE | NF de saída | Antes de gravar SF6 | não há | lógico: grava ou não | 655867815 |
| SPCOBREC | Faturamento | Preenche F6_COBREC (ST/DIFAL; MV_GNRENF) | tipo, UF | número | 655881734 |
| MA960DUP | MATA960 | Gera o título da GNRE | não há | sem retorno | 655878630 |
| MA960DEX | MATA960 | Exclui o título na exclusão da GNRE | não há | sem retorno | 655879204 |
| MA960GREC | GNRE | Página de configuração por UF (tipo de documento, detalhe de receita, chave) | n/i | n/i | 607040232 |
| MT960MNU | MATA960 | Menu | aRotina | sem retorno | 655873508 |
| MT953TIT | MATA953 | Substitui a geração de títulos/GNRE | array de 17 posições | número do título, arrays de guia | 655874581 |
| CPAPUICMS | Apuração ICMS | Grava campos extras na SE2 | alias SE2 | n/i | 655875804 |
| DADOSTIT | GravaTit() (vale para todos os impostos) | Ajusta número da guia e vencimento | rotina | array número, vencimento | 655875732 |
| TITICMST | GravaTit() (MATA103/461) | Ajusta número, vencimento e natureza do título ST/DIFAL | rotina etc.; SE2 posicionada | n/i | 655862729 |
| NTFETHAB | Entrada e saída | Natureza do título FETHAB (MT) | origem, prefixo | natureza* | 702351811 |
| MT103GUIA | MATA103 | Decide gerar guia de ICMS-ST | aliases, filial, fornecedor, loja, espécie | lógico* | 655858034 |

### 1.6 SPED Fiscal (EFD ICMS/IPI)

| PE | Rotina/fonte | Registro/efeito | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| SPDFIS001 | SPEDFISCAL, FISA008, MATXSPED | 0200: mapeia tipos de produto próprios | aTipo, alias SB1 | aTipo | 698293613 |
| SPDFIS02 | SPEDFISCAL | 0190/0220/C170/C425/G140/H010/K200: unidade e quantidade | dados do item | unidade, qtde, fator, M/D | 649309716 |
| SPDFIS03 | SPEDFISCAL, FISA007 | CST por item (ICMS, IPI, PIS, COFINS) | chave FT_* e produto | array de 4 CST | 706922950 |
| SPDFIS04 | SPEDFISCAL | C170: descrição do produto | chave do item | texto | 649309906 |
| SPDFIS05 | SPEDFISCAL | C100: IND_PGTO, IND_FRT, IND_EMIT | alias, documento, C100 | array de 3 | 706922940 |
| SPDFIS06 | SPEDFISCAL | 0150: endereço e número | alias SA1/SA2 | logradouro, número | 706922693 |
| SPDFIS07 | SPEDFISCAL | H010: conta contábil | produto, tipo de saldo etc. | conta | 702821885 |
| SPDFIS08 | SPEDFISCAL | C100: DT_E_S | alias SFT | data | 706923173 |
| SPDFIS09 | SPEDFISCAL | C140/C141: parcelas | E/S | array de parcelas | 706923174 |
| SPDFIS10 | SPEDFISCAL | 1600: cartões | data de, data até | filial, participante, administradora, crédito, débito | 706923145 |
| SPDFIS11 | SPEDFISCAL e Contribuições | Altera a série | série, espécie | série | 619139743 |
| SPDFIS12 | SPEDFISCAL | C100 campo 03 (emitente), afeta C170 | aDoc | indicador* | 1042915801 |
| SPDFIS27 | SPEDFISCAL | Conta em C170, C300, C350, D100, D300, D500, 0300, 0500 | array | conta | 706922972 |
| SPEDFANT | SPEDFISCAL | 0005: fantasia | nenhum | texto | 706922286 |
| SPED0150 | SPEDFISCAL e Contribuições | 0150: participante completo | array de 13 campos | array alterado | 706922521 |
| SPED0205 | SPEDFISCAL, FISA008 | 0205: alteração do item | datas, produto | array de alterações | 706921537 |
| SPEDPROD | SPED | Produto quando o código é composto | alias SFT, registro, unidade | aProd | 706922410 |
| SPEDR450 | SPEDFISCAL, FISA007 | 0450: texto complementar | código | texto | 706924119 |
| SPEDR460 | SPEDFISCAL | 0460: observação do D190 | código | texto | 706924534 |
| SPDPINFO | SPEDFISCAL | C195 (alternativa à CDT), gera 0460 | NF, série, participante etc. | array | 706918629 |
| SPDIMP | SPEDFISCAL | C120 sem EIC e sem CD5 | dados da SFT | array | 642844654 |
| SPEDPTMS | SPEDFISCAL | Participantes e transporte | alias, cabeçalho | participante | 706923644 |
| SPEDRTMS | SPEDFISCAL | D100 a D190 de CT-e sem TMS | posição, registro, alias, campos | n/i | 696687353 |
| SPEDREGD | SPEDFISCAL | Bloco D350 e filhos | alias, filiais | Nil | 698289088 |
| SPEDH020 | SPEDFISCAL | H020 | produto | array | 697724847 |
| SPEDALTH | SPEDFISCAL | H010 por arquivo temporário | n/i | temporário com layout | 706921852 |
| SPEDG126 | SPDBLOCOG | G126 (CIAP) | posição G125, array, alias SFA, bem | array G126 | 706924094 |
| SPDFISBLCK | SPEDFISCAL | Substitui todo o bloco K | n/i | tabelas temporárias (FWTemporaryTable) | 723311922 |
| SPED1300 | SPEDFISCAL | 1300 a 1370 (combustíveis) | n/i | arrays | 645917395 |
| SPED1390 | SPEDFISCAL | 1390/1391 (usinas) | alias, datas, 0200, 0190 | array 0200 | 645917977 |
| SPED1400 | SPEDFISCAL | 1400 manual; desliga o padrão | datas, filiais | registros | 706922994 |
| SPED1601 | SPEDFISCAL | 1601 (pagamentos eletrônicos) | n/i | registros | 651921344 |
| SEFII | SEF II Pernambuco | 0205 | produto | array | 698288628 |

### 1.7 EFD Contribuições (⚠️ pré-2027, todos)

| PE | Rotina/fonte | Registro/efeito | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| EFDCON01 | Apuração/geração, FISR101 | WHERE principal; só tabelas de itens | WHERE | WHERE | 706916934 |
| EFDCON02 | FISA001 | Base de PIS/COFINS | alias SFT | número | 682443600 |
| EFDCON03 | EFD | Conta do F100 (origem financeiro) | tabela SE1/SE2/SE5/SEI, chaves, natureza, recno | conta | 706916730 |
| EFDCON04 | FISX001 | Descrição, processo e conta dos ajustes M110/M220/M510/M620 | 13 parâmetros | array de 4 | 513419559 |
| CPCPOADC | FISX001 / FISA001 | Grava campos na SE2 da apuração | alias SE2 | Nil | 706917929 |
| SPDF500A | SPEDXFUN, FISA001 | Query do F500 | FROM, WHERE | idem | 706917954 |
| SPDF500C | EFD | Query de processos do F500 | FROM, WHERE | idem | 706918471 |
| SPD1900A | FISA008 (Reg1900) | WHERE do 1900 | WHERE | WHERE | 706918007 |
| SPDPC0140 | EFD | 0140: razão social | alias SM0 | array | 706918402 |
| SPED0035 | EFD | 0035 (SCP): CNPJ e nome | CNPJ, nome | idem | 706918451 |
| SPDPC1800 | FISA008 | 1800 (incorporação) | datas | registro | 706917064 |
| SPDPCANT | SPEDPISCOF | M300/M700 diferidos anteriores | arrays M300/M700 | array | 706917447 |
| SPDPCD | EFD | M230/M630 diferimento | datas | arrays | 706917552 |
| SPDPCIMOB | EFD | F200 a F211, 1010, 1020 (imobiliária) | n/i | array | 706916768 |
| SPDRECBRUT | EFD | 0111: receita bruta imobiliária | n/i | 3 receitas | 706917512 |
| SPDPIS06 | FISA007 | C600 | array C600, alias | C600 | 706918548 |
| SPDPIS07 | EFD | 0500 (conta de C170/C180) | n/i | conta | 656057151 |
| SPDPIS08 | FISA007 | C100: DT_E_S | alias SFT, chave | data | 706918476 |
| SPDPIS09 | EFD | Acrescenta F100, 0150, 0500, 0600 (CL2) | filial, datas | array | 706917378 |
| SPDPISTR | EFD | D350, D359, 1010, 1020 | filial, datas, alias | arrays | 706919591 |
| SPDPISIC | EFD e ICMS/IPI | A110/C110 (alternativa a MV_SPDIFC), gera 0450 | n/i | n/i | 641434528 |
| SPDRA170 | FISA008 | A170: centro de custo (serviços) | CC, alias | array com CC | 706917977 |
| SPEDCP210 | FISA001 | Ajustes da CPRB (tabela CKK); não é PIS/COFINS puro | datas, filiais, gravação | ajustes e complemento | 706918808 |
| SPEDM350 | FISA001 | M350 PIS folha | filial, datas | array de 5 | 706917079 |

### 1.8 Retenções, DCTF e DIRF

| PE | Rotina/fonte | Quando é chamado | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| MT103DRF | MATA103X | Combo DIRF e código de retenção na entrada | combo, código | idem (array) | 656048278 |
| VLCODRET | MaGrvCdr | Valida código de retenção na aba Impostos | imposto, código | lógico | 655865917 |
| MTA983VP | Relatório mensal PIS/COFINS ⚠️ pré-2027 | Valor pago no mês | valor | valor | 655877577 |
| MT982MNU | MATA982 | Menu | aRotina | n/i | 655876629 |
| MT983MNU | MATA983 | Menu | aRotina | n/i | 655876870 |
| A978CAD | MATA978 (DCTF) | Tratamento de filiais | n/i | n/i | 700502739 |
| A978COMP | MATA978 | Compensações por título manual | dados do título TX | formalização, processo (R12) | 700503072 |
| A978ENDCOB | MATA978 | Dados do registro R02 | n/i | array | 700503386 |
| A978R10 | MATA978 | Gera ou não o R10 (ex.: por natureza) | chave | lógico | 700502256 |
| A978WIZ | MATA978 | Parâmetros extras no wizard | painel | painel | 702824672 |

### 1.9 Arquivos magnéticos e instruções normativas

| PE | Rotina/fonte | Efeito | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| A940DES | MATA940 Sintegra | Descrição do produto | E/S, NCM, descrição, TEC | texto* | 700502421 |
| A940NCM | MATA940/940A | NCM | E/S, NCM, produto, TEC | NCM | 698293891 |
| A940PRD | MATA940 | Código do produto | idem | código | 700503324 |
| A950PRD | MATA950 (FSESTINV) | Código do produto | alias SB1 | código | 702823353 |
| MA950INV | MATA950 | Quantidade e valor do último inventário | n/i | array qtde, valor | 702824928 |
| MA950QRY | MATA950 (FsPrdInv) | Query da SB9 | query | query | 702824349 |
| MT940SF3 | MATA940 | Campos extras na query SF3/DT6 | não há | lista de campos | 706919624 |
| M940GR88 | MATA940A | Grava registro 88 (MG) | não há | texto | 655879217 |
| M940TP88 | MATA940A | Layout do registro 88 (MG) | não há | texto | 655881641 |
| MTGETS | Sintegra | Série/subsérie | série, tipo | texto | 655878733 |
| MTATIP70 | MATA940 | Registro 70; usar junto com o 71 | array SF3 | n/i | 700504004 |
| MTATIP71 | MATA940 | Registro 71 (temporário R71) | registro | Nil | 706924210 |
| MTREG71 | MATA940 (TMS) | Após gravar o 71 | filial, CT, série | sem retorno | 706925317 |
| MTA56E | Sintegra 56 | Itens de entrada (veículos) | alias, item | Nil | 655858598 |
| MTA56S | Sintegra | Itens de saída modelos 01/04/55 com ISS zerado | alias SD2, item | n/i | 705460938 |
| CV115MUN | MATXMAG (D5Proc) | Município no formato IBGE (Conv. 115) | alias SA1 | nome | 700503591 |
| DIEFDCT | DIEF-CE | Itens do registro DCT | não há | array de 6 (entrega, coleta, unidade, qtde) | 702821962 |
| DIEFRJPG | DIEF-RJ | Registro 05 (base SE2) | produto, alíquota | não há | 702823593 |
| DMSC48TP | DIME-SC | Registro 48 (MV_RG480xx) | n/i | município, tipo, valor | 630989032 |
| PRCAT44 | Portaria CAT 44 SP | Alíquota, preço, MVA, preço final | produto e valores | valores | 700503183 |
| FCIPROC001 | FISA061 (FCI) | Parcela importada e saídas | produto, datas | valor, saída, novo | 805990999 |
| FSA231UND | FISA230 (ST SC) | Unidade do documento (F1M) | alias | array de 4 | 525806711 |
| FSA235UND | FISA235 (DT-e AM) | Unidade do documento | n/i | unidade, qtde* | 539529003 |
| FSA302FMOV | FISA302 (ressarcimento ST) | WHERE dos movimentos | WHERE | WHERE | 631311816 |
| FSELADM | IN 86 (MOVRSE5/MOVPSE5) | Filtro extra da SE5 | não há | lógico | 702825180 |
| MT8655CTA | IN 86 (NOR08655.INI) | Conta contábil nos arquivos | arquivo, alias | conta | 702824418 |
| DCRECF | DCR-E | Produto fabricado ou comprado (página confusa) | n/i | n/i | 672569709 |
| ICPADSUF | SUFRAMA | Bloqueia item selecionado | mensagem | mensagem preenchida bloqueia | 655867286 |

### 1.10 CIAP e ativo

| PE | Rotina/fonte | Efeito | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| MT905MNU | MATA905 | Menu | aRotina | n/i | 642643551 |
| MT906MNU | MATA906 | Menu | aRotina | n/i | 642643651 |
| MT906CTM | MATA906 | Campo customizado da SFA na baixa | n/i | n/i | 642644112 |
| MT906VLD | MATA906 | Valida a baixa do bem | NF, série, data, cliente, loja, item, evento, filial | lógico | 642644946 |
| MT907MNU | MATA907 | Menu | aRotina | n/i | 672569089 |
| MT908MNU | MATA908 | Menu | aRotina | n/i | 672569100 |

### 1.11 Relatórios e livros

| PE | Rotina/fonte | Efeito | Parâmetros | Retorno | pageId |
|---|---|---|---|---|---|
| ART153 | MATR930 | Descrição da observação | n/i | texto | 699817365 |
| MATR930A | MATR930 | Complementa observações | aOBSERV | n/i | 655856641 |
| MATR921 | MATR921 | Substitui a listagem para transcrição | nenhum | nenhum | 699817327 |
| MATR931 | MATR931 (descontinuado 31/10/2024) | Antes da impressão | nenhum | n/i | 699817266 |
| MATR932 | MATR932 (descontinuado 31/10/2024) | Relatório próprio P1A/P2A | nenhum | n/i | 642641477 |
| MATR941 | MATR940 (apuração ICMS P9) | Substitui a impressão | n/i | n/i | 793212524 |
| MATR943 | MATR943 (IPI P8) | Substitui a impressão | nenhum | qualquer | 655869490 |
| MTR935C | MATR935 | Aglutina por CNPJ+IE com SB1 exclusiva | n/i | lógico* | 642636800 |
| MTR94501 | MATR945* | Alíquota de Funrural | fornecedor, loja, pessoa | alíquota | 642639843 |

### 1.12 Só no BC (versões antigas, localizados, IN 68)

| PE | Rotina/fonte | Efeito | pageId |
|---|---|---|---|
| CEXECPRE / CEXECPOS | CFGX046 (IN 68) | Pré e pós-processamento; nome vem do .INI | 6077012 / 6077010 |
| FILTSD1, FILTSF1 | CFGX046 | Filtro de itens/NF de entrada | 6077022 / 6077026 |
| FILTSE1, FILTSE2, FILTSE5 | CFGX046 | Filtro de receber, pagar, baixas | 6077023 / 6077024 / 6077025 |
| MTA8586 | Sintegra 85/86 | Exportação | 6077086 |
| MTA940B | MATA940 | Antes de gravar o registro 71 | 6077095 |
| MT926CDL | MATA926 | Complemento de exportação | 556397718 |
| SPDPIS05 ⚠️ pré-2027 | SPEDPISCOF | Indicador de pagamento e frete | 6077189 |
| M992INT / M992ALT / M992MNU | MATA992 | Pós-inclusão, pós-alteração, menu | 6077041 / 6077040 / 6077042 |
| M997FILT | MATR997 | Filtro de contas | 6077046 |
| M999AMNU, MA994MNU, MA998MNU, MA999MNU, MT902MNU | MATA99x/902 | Menus | 6077047, 6077054, 6077055, 6077056, 6077070 |
| FISINUNFE | SPEDNFE | Antes da inutilização; pode alterar o XML | 578617818 |
| LOCXD2D1 | Localizados | Campos da SD2 para a SD1 | 6077034 |
| DIOTFILT | DIOT México | Filtro | 6077019 |
| ARGMNTNFE | ARGNFE | Monitor de e-Fact (Argentina) | 223919834 |

### 1.13 Top 20 para serviços e reforma

| # | PE | Uso | Cuidado | pageId |
|---|---|---|---|---|
| 1 | MTA920I | Completar SF2/SD2/SFT/SF3 da NF manual | Permite mudar valores; risco de descasar livro e financeiro | 706117958 |
| 2 | MTA920L | Ajustar SF3 (observação, campos municipais) | Só SF3; conferir SFT depois | 706118883 |
| 3 | MTA920C / MT920IT | Campos próprios no cabeçalho e itens | Valores de tributo alterados aqui são ignorados | 706117640 / 705435169 |
| 4 | MT100TOK | Validar código de serviço, município, ISS antes de gravar | Nome conhecido também no MATA103; testar a origem (FunName) | 773516032 |
| 5 | MT920TOK | Barrar exclusão indevida | Apesar do nome, é da exclusão | 706121037 |
| 6 | MTDESCRNFE | Descrição do serviço no RPS | Limite 999; vale para impressão, conferir o XML à parte | 698287072 |
| 7 | MTIMPNFE | Gravar dados após retorno da prefeitura | Roda por nota; manter leve e restaurar área | 698288301 |
| 8 | MTIMPRPS | Impedir impressão de RPS | Retorno lógico | 698288864 |
| 9 | MT950TAG | Ajustar descrição do serviço no XML | Ligado ao MATA950; confirmar se o município usa | 702823821 |
| 10 | A954VCTO | Vencimento do ISS conforme calendário municipal | Tratar dia não útil | 642633323 |
| 11 | DADOSTIT | Número e vencimento de guia/título de imposto | Vale para todos os impostos; filtrar pela rotina | 655875732 |
| 12 | MT914RET | Livro de ISS com retenção controlada fora do padrão | Substitui o cálculo; documentar | 642643692 |
| 13 | MATUCOMP | Preencher complementos após NF (compras, faturamento, fiscal) | Executa em toda NF | 642645988 |
| 14 | XFCD2SFT | Ajustar CD2 gravada | Controlar posição e área; a CD2 é do modelo legado, conferir efeito com FISA170 | 706120071 |
| 15 | MAEXCEFISC | Exceção por regra própria (ISS S/N, alíquota) | Devolver 33+ posições; não alcança necessariamente regras do FISA170 | 642844320 |
| 16 | MT089CD / MT089TES | TES de serviço por regra própria | MT089CD desliga o desempate padrão | 702350420 / 658234488 |
| 17 | MT103DRF | Código de retenção nos serviços tomados | DIRF: conferir vigência da obrigação (Reinf) | 656048278 |
| 18 | MACALIRRF / MAFISBIR | Acúmulo e base de IR | Filtro mal feito muda retenção | 655862069 / 655864397 |
| 19 | SPDFIS001 / SPEDPROD | Tipo 09 (serviços) e cadastro no 0200 | Só SPED Fiscal | 698293613 / 706922410 |
| 20 | SPED0150 / SPDFIS06 | Corrigir participante e endereço | Afeta também EFD Contribuições (0150) | 706922521 / 706922693 |

Menção: FISTMOV (trava de data fiscal), MAFISOBS (observação do livro), SPDFIS27 (conta contábil), SPDRA170 (⚠️ pré-2027, centro de custo no A170).

## 2. Banco de Conhecimento

### 2.1 ISS, serviços, retenções e municípios

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| ISS | Retenção de ISS | Natureza, TES, produto, cliente e MV_* | 6076798 |
| ISS | Retém sem ED_CALCISS | MV_ISSRETD = .F. | 272713962 |
| ISS | Alíquota por município (CE1) | FISA052, MV_ISSXMUN, B1_MEPLES | 243649898 |
| ISS | Serviços diferentes no mesmo pedido | MV_NFEQUEB = .T. | 236588538 |
| NFS-e | Cachoeirinha/RS E165 e E512 (isento) | MV_NFSEMOD, MV_ISSZERO, F4_LFISS = O | 240292598 |
| Declaração | SefinNet Florianópolis | MATA950 + SEFINSC.INI (boletim P11) | 6076503 |
| INSS | Cumulatividade | MV_INSACPJ = 1, MV_VLRETIN, MV_ACMINSS | 51253274 |
| DIRF | Liberar código na entrada | MV_VISDIRF = 1 | 66125908 |
| Contábil | MATA910/920 por LP | MATA997 com LP 6A7/6B7 | 236433496 |
| Contábil | LP das notas manuais | Contabilização só off-line | 164004469 |
| Transparência | Lei 12.741 | FISA092 (IBPT) e FISA070 | 145365032 |

### 2.2 SPED Fiscal e Contribuições

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| SPED | Manual do SPEDFISCAL (inclui Bloco B) | Referência registro a registro | 238035285 |
| SPED | Chave da NF no C100 e situação | FT_DTCANC (02), F3_CODRSEF (04 denegada) | 6076078 |
| SPED | NF cancelada/inutilizada | F3_DTCANC, F3_OBSERV, CODRSEF 102, FT_* | 243012429 |
| SPED | E300/E310/E316 (DIFAL) | Calcular DIFAL origem/destino; perguntas de guia | 236603009 |
| SPED | 0205 alteração de item | Histórico AIF | 239024536 |
| SPED | 0220 conversão | B1_SEGUM e B1_CONV | 239010450 |
| SPED | H020 | B5_ALTTRIB ou FISA120; FISA116 | 237391552 |
| SPED | 1200/1210 | Créditos extra da MATA953 (CE5/CE6); FISA034 só consulta | 338381972 |
| SPED | 1700 | AIDF eletrônica (MATA914, SFS) | 63275852 |
| SPED | VL_MERC com ST/IPI sem crédito | Somar ao valor da mercadoria | 243633487 |
| SPED | IPI de atacadista não contribuinte | Orientação C100/E5xx | 243637167 |
| SPED | 0300/G125 parcelas diferentes de 48 | F9_PARCRED = Sim | 239014934 |
| SPED | G125 campo 04 | Regra por F9_DTENTNE, FA_TIPO, FA_MOTIVO | 240297337 |
| SPED | G125 manual | MV_F9SKPNF e campos F9_* | 240297555 |
| SPED PE | SPDFIS03 (2 versões), 06, 09, 10 (2), 11; R450 | Ver catálogo; BC é documentação antiga | 6077157, 6077125, 6077171, 6077180, 6077182, 338383963, 552098661, 6077205 |
| Contrib. ⚠️ pré-2027 | Bloco P (CPRB) | FISA001/008, MV_CFAREC, MV_CFEREC (CPRB não é PIS/COFINS) | 236603180 |
| Contrib. ⚠️ pré-2027 | F600, 1300, 1700 (retido na fonte) | A1_REC*, B1_*, F4_PISCOF, ED_* | 237384620 |
| Contrib. ⚠️ pré-2027 | F100 de saída sem escrituração (ND) | Espécie na tabela 42, MV_ESPECIE, MV_DCSSPD | 239034942 |
| Contrib. ⚠️ pré-2027 | P200 COD_REC | Códigos de receita da CPRB | 240307665 |
| Contrib. ⚠️ pré-2027 | F100 campo 19 | MV_DESCDOC ou PE SPD10019 | 244719118 |
| Contrib. ⚠️ pré-2027 | Bloco I (financeiras) | Tabelas de deduções da Receita | 244444669 |
| Contrib. ⚠️ pré-2027 | PIS/COFINS apuração no pedido | Criar campos C7_* (inclui INSS) | 239030982 |
| Contrib. PE ⚠️ pré-2027 | SPDPCANT, SPDPIS06 | Versões antigas | 6077219, 6077222 |

### 2.3 Documentos fiscais, complementos e TES

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| Devolução | Parcial proporcional | F4_DEVPARC = Sim | 113804863 |
| Devolução | CST da TES e não da origem | MV_CSTORI = F | 239027729 |
| Devolução | Sem levar frete | MV_DEVTOT = .F. | 51253263 |
| Complemento | Alerta A926DOCOBR | Informar documentos referenciados | 240293956 |
| Complemento | ICMS-ST compra / venda | Tipo complemento, NF de origem, TES zerada | 61932639 / 61932634 |
| Complemento | ST com valor contábil zerado | TES sem cálculo, agrega = Não | 61932622 |
| Complemento | ICMS/IPI devolução compra / venda | Cadastrar o par cliente/fornecedor; NF origem manual | 61932600 / 23200272 |
| Complemento | Medicamento e rastreabilidade | Preencher os dois complementos | 364916896 |
| Importação | NF sem EIC | A2_EST = EX, CFOP 3xxx | 6076840 |
| ICMS | Deduzir ICMS com redução (AGREG = D) | MV_DBRDIF | 334342114 |
| ICMS-ST | Título só do ST em entrega futura | F4_DUPLIST = Sim | 128682786 |
| ICMS-ST | Frete na base (RS) | MVA por UFxUF, exceção, produto | 189316350 |
| ICMS-ST | Frete pela MATA116 | MV_FRETEST, MV_M116FOR, MV_ICMPAD | 244440700 |
| ICMS-ST | Agrega valor B (EIC) | MV_TIPOB | 120784204 |
| ICMS-ST | Base dupla consumo | MV_UFBDST | 238029250 |
| ICMS | DIFAL EC 87 | MV_ICMPAD, MV_ESTICM, MV_ESTADO | 223162116 |
| Exceção | F7_UFBUSCA | Só entradas: 1 destino, 2 origem | 235592708 |
| Transporte | UF/município origem e destino | F1_UFORITR, F1_MUORITR, F1_UFDESTR, F1_MUDESTR | 345540649 |
| Transporte | Escrituração do CT do TMS | MV_TMSUFPG | 235313061 |
| Livros | ICMS-ST na coluna do próprio | F4_LFICMST | 235313076 |
| Livros | IPI somado ao ICMS em Outros | TES com LF = Outros, IPI na base | 6076787 |
| Livros | Espécie 55 ou SPED no MATR930 | MV_SPED55 | 6076942 |
| Livros | MATRAPR resumo ICMS/IPI | Relatório personalizável | 761009305 |
| Geral | Central ICMS | Página de links | 548377992 |

### 2.4 Apuração de ICMS/IPI

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| Apuração | Refazer após título baixado | MV_REFAPUR = .T. e Gera Título = Não | 165283478 |
| Apuração | Nome do arquivo da apuração | Padrão do .IC0 em \system | 51253287 |
| Apuração | Pergunta "Imprime Crédito ST" | Trabalha com F4_CREDST | 142812281 |
| Apuração | Outros débitos/créditos automáticos (SC) | Simples SC e CIAP | 236600810 |
| Apuração | Programa portuário PE | Estorno automático na MATA953 | 224443673, 187534468 |
| Ressarcimento | ICMS-ST RS (FISA004) | Decreto 54.308/2018 | 463811572 |
| P9AUTOTEXT | AM | Arquivo de ajustes; traz o aviso do fim da SF4 fiscal | 191466487, 185754652 |
| P9AUTOTEXT | GO, MG, MT, RJ, RN | Ajustes automáticos por UF (boletins/PDF) | 6076306, 6076348, 36308664, 6076411, 23199926 |
| P9AUTOTEXT | SC, SP | Idem | 139002031, 237391625, 6076505, 6076474 |
| PE | PROCAPUR, A952CONT, MGETAPUR, A950PRD, A978ENDCOB | Cópias antigas dos PEs | 407113308, 6077128, 6077068, 6077002, 6077139 |

### 2.5 Arquivos magnéticos estaduais

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| DIME-SC | Quadros 47 e 90 | MV_CMPEXTR/MV_CFREG47; MATA950 DIMESC.INI | 66619373, 66619269 |
| DIME-SC | Quadros 91 a 94 (encerramento) | Wizard do DIMESC.INI | 66619290, 66619316, 66619327, 66619358 |
| DIME-SC | Registro 34 itens 120/130 | DIFAL na apuração (F0I_*) | 244726442 |
| GIA-ST | Campo 35 (local) | MV_CIDADE | 237375478 |
| Sintegra MG | Registro 88STES | F4_RGESPST, MV_RGESPST, MVA no produto | 240302518 |
| SP | CAT 85 (Nota Paulista) | MATA950 | 185758099 |
| SP | CAT 95 (combustíveis) | MATA940 | 6076924 |
| FCI | Funcionamento | MV_FCI*, FISA061 | 307825884 |
| Polícia Civil | Mapa MATR947 | B5_PRODPF e estrutura | 271182864 |

### 2.6 DAPI-MG

Regra geral: a coluna ou linha vem de CFOP (D1_CF/D2_CF) e campos da TES. Formato: linha = pageId.

| Tema | Solução/uso | pageId |
|---|---|---|
| Colunas 04 a 07 | F4_SITTRIB, F4_LFICM, MV_DAPIC04 | 04=60523357; 05=60523325; 06=60523330; 07=60523334 |
| Colunas 08 a 11 | CST 51, 50, ST, 90, redução | 08=60523343; 09=60523345; 10=60523349; 11=60523355; 11 redução=60523340 |
| Linhas 016 a 024 | CFOP de entrada interna | 016=60522880; 017=60522882; 018=60522886; 019=60522899; 020=60522911; 021=60522915; 022=60522918; 023=60522921; 024=60522927 |
| Linhas 026 a 034 | CFOP de entrada interestadual | 026=60522932; 027=60522936; 028=60522939; 029=60522943; 030=60522949; 031=60522951; 032=60522955; 033=60522961; 034=60522968 |
| Linhas 036 a 041 | CFOP de importação | 036=60522971; 037=60523002; 038=60523004; 039=60523007; 040=60523016; 041=60523018 |
| Linhas 044 a 050 | CFOP de saída interna | 044=60523206; 045=60523210; 046=60523213; 047=60523218; 048=60523232; 049=60523238; 050=60523242 |
| Linhas 052 a 058 | CFOP de saída interestadual | 052=60523247; 053=60523249; 054=60523253; 055=60523257; 056=60523259; 057=60523261; 058=60523267 |
| Linhas 060 a 062 | CFOP de exportação | 060=60523276; 061=60523282; 062=60523290 |
| Linhas 076 a 086, 101, 102 | ICMS-ST com F4_OBSSOL = Sim | 076=60523294; 077=60523303; 082=60523305; 083=60523314; 084=60523322; 085=60523026; 086=60523029; 101=60523031; 102=60523308 |
| Linha 087 | Saldo credor anterior (.IC0) | 51251115 |

### 2.7 CIAP

| Tema | Título resumido | Solução/uso | pageId |
|---|---|---|---|
| CIAP | Devolução não baixa sozinha | Baixar na MATA906 | 6076091 |
| CIAP | "Crédito incorreto ou já apropriado" | Campo de item da NF e MV_F9ITEM | 54428497 |
| CIAP | Composição das saídas | SD2 por emissão, MV_P3CIAP | 51251109 |
| CIAP | Parcela varia no mês | ICMS/48 vezes o fator | 51253328 |
| CIAP | Atualiza SF9 reduz parcelas | Conta meses decorridos | 51251122 |
| CIAP | Divergência no livro | Mês de baixa (quadros 2 e 3) | 51249697 |
| CIAP | Livro zerado | Período de 12 meses no modelo C | 6076089 |
| CIAP | NF de crédito (2 artigos) | Entrada complemento ICMS, CFOP 1604, F4_AJUSTE | 6076095, 235337619 |
| CIAP | DIFAL no crédito | MV_DACIAP = S | 75268490 |
| CIAP | A100CIAPDE / A905TUDOK / A906BAIXA / AF240CLASS | Estornar apropriação; conferir ICMS; data base; baixar no ATF | 6076093, 6076088, 6076092, 6076094 |
| CIAP | Excluir NF que alimentou | Sem apropriação; ATF primeiro | 6076090 |
| CIAP | Configurar para SPED | TES credita ICMS e atualiza ativo | 235337616 |
| CIAP | Livro RJ | Rotina específica | 235337622 |
| CIAP | Transferência entre filiais | MV_FILTRAN, tipo evento 3 | 235337625 |
| CIAP | Totais de saídas na MATA906 | MV_CIAPTOT, MV_CIAPVER, MV_CIAPCFO, F4_CIAPTRB | 239022208 |
| CIAP | Datas do livro modelo C | Fiscal anual; ativo 48 meses | 239022354 |
| CIAP | FA_TIPO e FA_MOTIVO | Automáticos pelo processo | 244422180 |

Sem conteúdo útil: 6076087 (BC FAQ CIAP), 51253213 (FAQ DAPI), 66619253 (FAQ DIME), 6076992 (PE sem texto).
Demais cópias antigas de PEs no BC (mesmo assunto do catálogo 1) estão em 2.2, 2.4 e 2.8.

### 2.8 Cópias de PEs no BC (documentação antiga)

| PE | pageId | PE | pageId |
|---|---|---|---|
| MT914RET | 6077117 | MT940SF3 | 6077147 |
| MT914DED | 6077122 | MTATIP71 | 6077098 |
| MTDESCRNFE | 6077099 | XFISLF | 6077129 |
| ICPADSUF | 6784127 | MA080BUT | 6784260 |
| MATR943 | 6077065 | MAVLDCQry | 542151249 |
| MT080MEM | 73076042 | MT540EXC | 6077206 |
| CONAUXNF | 6077156 | | |

### 2.9 As 20 entradas mais úteis para serviços

| # | Sintoma | Causa provável | Solução | pageId |
|---|---|---|---|---|
| 1 | Nota sem retenção de ISS | Cadastro incompleto | ED_CALCISS, F4_ISS, F4_LFISS, B1_ALIQISS, B1_CODISS, A1_RECISS = Sim | 6076798 |
| 2 | ISS retido abaixo do mínimo, ou não retido | Regra de mínimo | A1_FRETISS e MV_VRETISS | 6076798 |
| 3 | Valor do ISS errado na base | ISS por fora ou por dentro | Conferir A1_INCISS | 6076798 |
| 4 | Vencimento do título de ISS errado | Parâmetros de data | MV_VENCISS, MV_DIAISS; PE A954VCTO | 6076798 |
| 5 | Entrada retém ISS sem natureza pedir | MV_ISSRETD = .T. | Mudar para .F. | 272713962 |
| 6 | Alíquota igual para todo município | Sem tabela CE1 | FISA052, MV_ISSXMUN = .T., B1_MEPLES | 243649898 |
| 7 | NF de serviço ignora item diferente | Aglutinação | MV_NFEQUEB = .T.; faturar pela MATA460A | 236588538 |
| 8 | Rejeição E165/E512 em isento | XML sem alíquota e base | MV_ISSZERO, MV_NFSEMOD, TES isenta (ver por filial) | 240292598 |
| 9 | Bloco B recusa código de serviço | Código municipal fora da LC 116 | MATA963 (CDN_CODLST sem ponto); SX5 tabela 60 | 238035285 |
| 10 | ISS no município errado | B1_MEPLES, F2_MUNPRES, F1_INCISS | Revisar regra EP x LES | 238035285 |
| 11 | B470 sem valores | Apuração não rodada | FISA300 antes de gerar; outro município fica fora | 238035285 |
| 12 | Retenção de tomado some do mês (B440) | Reconhece na baixa | Esperado; nas prestações é na emissão (FT_RECISS 2/1) | 238035285 |
| 13 | NF manual não contabiliza | LP próprio | MATA997 com 6A7/6B7 (off-line) | 236433496 |
| 14 | INSS não retido | Acúmulo e mínimo | MV_INSACPJ, MV_VLRETIN, MV_ACMINSS | 51253274 |
| 15 | Sem campo de código DIRF | Desabilitado | MV_VISDIRF = 1 | 66125908 |
| 16 | NF cancelada/inutilizada errada no SPED | Campos do livro incompletos | Conferir F3_DTCANC, OBSERV, CODRSEF, FT_* | 243012429 |
| 17 | Declaração de Florianópolis | Arquivo próprio | MATA950 com SEFINSC.INI; endereço com vírgula antes do número | 6076503 |
| 18 | Carga tributária ausente na nota | Lei 12.741 sem tabela | Importar IBPT (FISA092/FISA070) | 145365032 |
| 19 | Devolução muda alíquota ou CST | Recalcula ou herda | F4_DEVPARC, MV_CSTORI | 113804863 / 239027729 |
| 20 | Onde configurar tributo daqui em diante | SF4 fiscal em descontinuação | Migrar para FISA170 | 191466487 |

Parâmetros vêm do TDN. Conferir existência e conteúdo no SX6 antes de usar.

### 2.10 Municípios e estados com conteúdo específico

| Local | Conteúdo | pageId |
|---|---|---|
| Florianópolis/SC | SefinNet (ISS) | 6076503 |
| Salvador/BA | DMS (tipo da NF) | 702823119 |
| Vitória/ES | ISISS (observação do RPS) | 702824759 |
| Cachoeirinha/RS | NFS-e isenta | 240292598 |
| Porto Alegre/RS | MV_PRETISS (responsável pelo recolhimento) | 6076798 |
| DF | Bloco B (inferência minha: exigência do DF; o trecho lido não diz) | 238035285 |
| SC | DIME, P9AUTOTEXT, apuração Simples, DRCST | 66619373, 236600810, 525806711 |
| MG | DAPI, Sintegra 88, P9AUTOTEXT | 60523357, 240302518, 6076348 |
| SP | CAT 44, 85, 95, P9AUTOTEXT | 700503183, 185758099, 6076924 |
| RS | ICMS-ST (FISA004, frete) | 463811572, 189316350 |
| RJ | DIEF, CIAP, P9AUTOTEXT | 702823593, 235337622 |
| PE | SEF II, programa portuário | 698288628, 224443673 |
| CE | DIEF, ST/DIFAL abaixo de R$ 1 | 702821962, 655881921 |
| AM | DT-e ressarcimento ST, P9AUTOTEXT | 539529003, 191466487 |
| MT | FETHAB, P9AUTOTEXT | 702351811, 36308664 |
| GO, RN | P9AUTOTEXT | 6076306, 23199926 |

Declarações municipais de ISS nesta carga: só Florianópolis, Salvador e Vitória. Outros municípios não aparecem.

## 3. Armadilhas e padrões recorrentes

### 3.1 Armadilhas
- **MT920PN compilado** tira a tela do MATA920 (706123748). Nunca compilar "para testar".
- **MT920IT e MTA920C** não gravam tributo (705435169, 706117640). **MTA920I** grava tudo (706117958).
- **PE que substitui o padrão:** MT914RET, SPDFISBLCK, SPED1400, MT953TIT, MATR921/941/943. Depois dele, a manutenção é do cliente.
- **MT089CD** desliga o desempate padrão da TES inteligente (702350420).
- **Nome engana:** MT920TOK é exclusão; MT100TOK aqui é MATA920; MAPISDIF diz Cofins e é PIS.
- **Página errada ou copiada:** MA920AQISS (ISS x Funrural), MTA910I e MT910LOK (falam em exclusão), MFISIMP (retorno descreve CST).
- **Duas páginas, contratos diferentes:** SPDFIS03 e SPDFIS10. Vale a página de PE mais nova e o teste.
- **Retorno "Array of Record"** aparece em campos que são lógicos ou texto. Os tipos do TDN não são confiáveis.
- **EFDCON01** só mexe nas tabelas de itens (706916934).
- **MTA930F1/F2:** o retorno é a condição que NÃO deve ser reprocessada.
- **Relatórios descontinuados:** MATR931 e MATR932; usar Smart View.
- **ISS zerado em isento:** MV_ISSZERO por filial, exclusivo só onde o município exige.
- **Bloco B:** só código LC 116; retenção de tomado entra na baixa.

### 3.2 Padrões recorrentes
- Dados em PARAMIXB; muitos PEs de NF manual não recebem nada e usam variáveis Private ou tabela posicionada.
- Sempre GetArea/RestArea ao mudar posição (o TDN reforça em MaCalc*).
- Menus: família xxxMNU recebe aRotina antes do browse.
- Query: EFDCON01, FSA302FMOV, SPDF500A/C, MA950QRY recebem a cláusula e devolvem a nova. Concatenar, não reescrever.
- Aviso padrão do TDN: PE que muda cálculo é responsabilidade do cliente.
- Muito conteúdo do BC é P10/P11. Conferir contra a 2510 antes de aplicar.
- Antes de PE: verificar se parâmetro, cadastro ou FISA170 resolve.

Esqueleto padrão (escrito aqui, não do TDN):

```advpl
User Function NOMEPE()
    Local aArea := GetArea()   // ler PARAMIXB, tratar só a rotina esperada
    RestArea(aArea)
Return xRet                    // mesmo tipo e tamanho do contrato
```

### 3.3 Reforma (CBS/IBS)
- Não há PE documentado aqui para CBS/IBS.
- MaCalc*, MAEXCEFISC e MaExcecao são do cálculo legado. Não presumir que alcançam regras do FISA170.
- PEs de EFD Contribuições, MaCalcPIS/COF, MACSTPICO e Ma*Dif ficam só para período até 31/12/2026 (retificações e encerramento).
