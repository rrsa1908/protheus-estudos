# Faturamento (SIGAFAT): Dashboards, Smart View, Portal Gestão de Vendas, Acervo e Localizações

Fonte: páginas do TDN baixadas em 22/12/2026 (`secoes\`). Os números entre parênteses são os pageId.
Foco: implantação de Backoffice em empresa de serviços no Brasil, release 12.1.2510.
Nada aqui foi testado no ambiente. O que aparece como "atenção" é observação minha sobre o texto.

## 1. Dashboards

### 1.1 Dashboard Backoffice, a base (567767216)

**O que é.** Painel web (PO UI) com cards e gráficos, organizados em visões. Há visões para Compras, Estoque, Faturamento, Fiscal, Financeiro e duas consolidadas por natureza.

**Pré-requisitos**

| Item | Exigência | pageId |
|---|---|---|
| Release | 12.1.33 ou superior | 567767216 |
| Binário | janeiro/2021 no guia; outubro/2021 na página de configuração (usar o mais novo) | 567767216, 593254737 |
| LIB | 06/01/2021 ou superior | 593254737 |
| Artefatos | Funções do Dashboard no RPO (erro NOFUNCW indica falta de patch); campos A1N_CUSTOM, A1P_CUSTOM e índice 2 da A1Q (pacote a partir de 17/03/2022) | 593254737, 668652759 |
| Serviços | AppServer com porta multiprotocolo; REST próprio não é necessário | 593254737 |
| Licença | As páginas do Dashboard não informam | - |

**Configuração**

1. appserver.ini: `[GENERAL] App_Environment=<ambiente>` e `[DRIVERS] MultiProtocolPort=1`.
2. SSL fica ativo por padrão na porta multiprotocolo. Com SSL, gerar o certificado, preencher `[SSLConfigure]` e usar `secureconnection=1` no smartclient.ini. Sem SSL, usar `MultiProtocolPortSecure=0` e `secureconnection=0`.
3. Reiniciar o AppServer.
4. Wizard FATA900 (707366113): aparece só para administrador quando as chaves faltam ou estão erradas.
5. Em load balance, master e slaves usam o mesmo tipo de comunicação.

Atenção: o exemplo de ini do TDN liga SSL2, SSL3 e TLS 1.0. Não copiar; são protocolos obsoletos.

**Uso**

- Home: escolher a visão, abrir Detalhes, filtrar, exportar para Excel (tela ou dados completos) (568924129).
- Cards: tipo, status, título, até 4 informações, filtro padrão e help (568924252).
- Gráficos: modelo, status, título, help, filiais e tipo (568924269).
- Visões: juntam cards e gráficos e liberam por usuário ou grupo. Só o administrador gerencia cards, gráficos e visões (568924275, 568924290).
- Não se exclui card ou gráfico que esteja em uma visão.
- Customizados: cadastrar os endpoints REST (card exige 4, gráfico exige 3) e clicar em Validar (668652759).
- LGPD: dados sensíveis aparecem ofuscados para quem não tem os acessos 192/193 (568924304).

**Tabelas** (569477259): A1N tipo de card, A1O cards, A1P tipo de gráfico, A1Q gráficos, A1R visões.

**Erros comuns** (593254737): 503 ou tabelas A1N a A1R vazias; "servidor não responde" (conferir ini e serviços); NOFUNCW (aplicar patch).

### 1.2 Dashboard Faturamento (592056675)

| Indicador | O que mostra | Base | pageId |
|---|---|---|---|
| Card Aptos a Faturar | Pedidos, itens, valor e valor que gera duplicata, liberados e sem nota | SC9 (pedido tipo N), F4_DUPLIC | 592301972 |
| Card Bloqueio de Crédito | Mesmos 4 totais para itens bloqueados por crédito | SC9 | 592301847 |
| Card Bloqueio de Estoque | Idem, por estoque | SC9 | 592056764 |
| Card Crédito e Estoque | Idem, com os dois bloqueios | SC9 | 592301904 |
| Gráfico NF por UF | Valor total de notas por estado, em barras, com detalhe nota e item | SD2/SF2 | 592056840 |

- Disponível a partir do 12.1.33. Os cards padrão consideram só a moeda 1.
- Filtros dos cards: emissão, produto, grupo, cliente, loja, nome, CFOP, condição de pagamento e entrega.
- Gráfico NF por UF: obrigatórios emissão inicial e final, tipo de NF e UF. Opcionais: grupo, CFOP, vendedor (do pedido F2_VEND1 ou do cliente A1_VEND), transferências entre filiais e "somente notas que geram financeiro".
- Menu de uso: Gerenciar Cards / Gráficos / Visões e Home (592311894).

Para serviços: o card Aptos a Faturar e os de crédito são os úteis. O gráfico por UF agrega pouco. Não há indicador de NFS-e, ISS, contrato ou receita recorrente.

### 1.3 Dashboard Modelo (625458809)

Visão pré-configurada com um Card Modelo e um Gráfico Modelo. Serve de exemplo para montar as demais visões. Mesmas tabelas A1N a A1R, a partir do 12.1.33.

## 2. Smart View no Faturamento (753633818)

### 2.1 Pré-requisitos e configuração

- LIB Label 20230918 ou superior.
- Dicionário atualizado pelo pacote mais recente da Expedição Contínua.
- Smart View instalado e integrado ao Protheus. O passo a passo está em "Smart View - Configuração do produto Protheus integrado ao Smart View", que não está nos arquivos baixados.
- Acesso pelo menu (Consultas > Smart View) ou pela função FATSVnnn.
- Personalização de campos e troca de relatório padrão: APCFG770 (no menu do Configurador a partir do 12.1.2310/2410/2510, conforme a página; antes disso, chamar a função).
- LGPD: objetos ofuscam dados sensíveis ou pessoais.
- A página raiz ainda diz "fase de testes até o release 12.1.2310". O texto está desatualizado.
- As páginas não informam licença.

### 2.2 Objetos gerais

| Objeto (programa, pageId) | O que mostra | Tabelas |
|---|---|---|
| Relação de Clientes (FATSV001, 758484201) | Cadastro de clientes | SA1 |
| Transportadoras (FATSV002, 754614632) | Cadastro de transportadoras | SA4 |
| Vendedores (FATSV003, 754247945) | Cadastro de vendedores | SA3 |
| Pedidos por Produtos (FATSV004, 764343633) | Pedidos por vendedor e produto: pedido, faturado, valor | SC5, SC6 |
| Pedidos x Clientes (FATSV005, 762718355) | Totais de pedidos por cliente e vendedor | SA1, SA3, SC5, SC6, SF4 |
| Duplicatas (FATSV006, 765104798) | Duplicatas do faturamento no período | SA1, SE1 |
| Devoluções de Vendas (FATSV007, 764334711) | Itens devolvidos | SA1, SB1, SF1, SD1, SE1 |
| Pedidos de Venda x Produtos (FATSV008, 764333534) | Quantidade pedida, faturada e valor por produto | SC5, SC6 |
| Faturamento Cliente x Qtde de Produto (FATSV009, 756472125) | O que cada cliente comprou, com vendedor e moeda | SD1, SD2, SA1 |
| Venda por Prazo de Pagamento (FATSV010, 765349121) | Faturamento por faixas de prazo | SF2, SD2, SE1 |
| Resumo de Vendas (FATSV011, 758501963) | Faturamento x outros valores, analítico e sintético | SD2, SF2, SF4, SE1, SJ3, SX5 |
| Pré-nota (FATSV012, 759925793) | Conferência do pedido: TES, impostos, condição, transporte | SC5, SC6 |
| Faturamento Real (FATSV013, 770954103) | Notas normais e complementares, devoluções e beneficiamento | SA1, SB1, SD1, SD2, SF1, SF2 |
| Recibos para Despacho (FATSV014, 770935769) | Minuta para a transportadora | SA1, SA2, SA4, SF2 |
| Faturamento por Cliente (FATSV015, 758510608) | Por cliente, estado ou valor; devoluções e filtro por TES | SA1, SF2 |
| Faturamento por Vendedor (FATSV016, 763250700) | Ranking e múltiplos vendedores | SA3, SF1, SD1, SF2, SD2, SF4 |
| Disponibilidade de Estoque (FATSV017, 772016124) | Saldo disponível após empenhos, pedidos e reservas | SB1, SB2, SC6, SC9 |
| Cancelamentos e Descontos (FATSV018, 785421753) | Notas canceladas ou com desconto, item a item | SF1, SD1, SF2, SD2, SA1, SE1, SBM |
| Comissões (FATSV019, 763258347) | Comissão por vendedor: base, %, valor | SA1, SA3, SE3, SE1 |
| Romaneio para Despacho (FATSV020, 772016412) | Romaneio por transportadora | SA1, SB1, SC5, SC6, SC9, SF2 |
| NF para Transporte (FATSV021, 766938092) | Notas por transportadora, com peso e valor | SA4, SF2, SD2 |
| Pick-list de Faturamento (FATSV022, 770962726) | Produtos a separar por nota | SD2, SB1, SB4 |
| Etiquetas para Embalagens (FATSV023, 784226365) | Etiquetas de volumes | SA1, SA4, SF2 |
| Carta de Correção (FATSV024, 784223700) | Impressão da carta, até 5 correções | SA1, SA2, SF1, SF2 |
| Notas Fiscais analítico/sintético (FATSV025, 773894666) | Notas do período com impostos e despesas, por cliente | SA1, SB1, SF2, SD2, SF4 |
| Notas Fiscais, visão de dados (FATSV025, 772036568) | Mesma informação em visão de dados | SA1, SA2, SA4, SB1, SF2, SD2, SF4 |
| Contratos de Parcerias (FATSV026, 786553339) | Contratos e seus pedidos e notas | ADA, ADB, SA1, SB1, SC5, SC6, SD2 |
| Pedidos de Venda (FATSV027, 759924166) | Pedidos a faturar ou todos, com bloqueios | SC5, SC6, SC9, SF4 |
| Orçamentos de Venda (FATSV029, 766949514) | Orçamentos, componentes e necessidade | SCJ, SCK, SCL, SA1, SB1 |
| Sugestões de Orçamento (FATSV030, 784763483) | Sugestões por produto | SBG, SBH, SB1 |
| Visitas (FATSV031, 785417302) | Visitas de vendedores a clientes | SA1 (a página só cita esta) |
| Pedidos não Entregues (FATSV032, 762709197) | Pedidos pendentes | SA1, SA3, SC5, SC6 |
| Oportunidades (FATSV033, 787869276) | Funil: estágio, vendedor, prospect, receita, status | AC1-AC4, AD1-AD4, AD9, AIJ, SA3, SB1, SU5, SUS |
| Lista de Preços por Cliente (FATSV034, 786550649) | Preços por cliente | SA7, SA1, SB1 |
| Produtos x Clientes (FATSV035, 770935930) | Amarração produto e cliente | SA7 |
| Pick-list de Pedidos (FATSV036, 786539427) | Separação por empenho | SB1, SC9, SDC |
| Pedidos com Grade (FATSV037, 785634705) | Quantidades em grade, pedidas e faturadas | SB4, SBV, SC5, SC6 |
| Curva ABC de Estoque (FATSV038, 784778997) | Consumo por região | SA1, SB1, SJ3 |
| Condições de Pagamento (FATSV039, 842698361) | Cadastro de condições | SE4 |

A lista não traz FATSV028. O relatório não informa o motivo.
A página raiz tem as colunas "Todos Países" e "Brasil", mas a marcação se perdeu no texto.

### 2.3 Objetos localizados (fora do Brasil; agrupador 789403545)

| Objeto (programa, pageId) | O que mostra | Tabelas | Disponibilidade |
|---|---|---|---|
| Documentos de crédito (FATSV500, 789403694) | Notas de crédito | SA1, SA2, SB1, SD1, SD2, SF1, SF2 | até 12.1.2510 |
| Documentos anulados (FATSV101, 905132429) | Saídas anuladas | SA1, SF3, SE4 | até 12.1.2410 |
| Faturas conciliadas (FATSV100, 880066600) | Faturas e contabilização | SA1, SF2, SE4, CT2, CTL, CV3 | até 12.1.2510 |
| Guia de Remessa (FATSV503, 1019341801) | Formato da guia | SF2, SD2, SA1, SB1 | a partir de 12.1.2610 |
| Layout de documentos de saída (FATSV504, 1021183527) | Fatura, NC e ND do México; MV_SVFATSA | SF1, SD1, SF2, SD2, SA1, SE4 | a partir de 12.1.2610 |
| Pedidos / Remito / Fatura (FATSV501, 793199279) | Rastreio pedido, remito e fatura | SA1, SB1, SC5, SC6, SC9, SD2 | a partir de 12.1.2410 |
| Pedido de Vendas formato (FATSV505, 1021182176) | Impressão do pedido | SC5, SC6, SA1, SE4, SYA, SB1 | a partir de 12.1.2610 |
| Orçamentos formato (FATSV506, 1017417784) | Impressão do orçamento; MV_ORCIMPR | SCJ, SCK, SA1, SE4, SYA, SB1 | a partir de 12.1.2610 |
| Remessa de Devolução (FATSV507, 1025213066) | Formato da remessa | SF1, SD1, SA1, SE4, SYA, SB1 | a partir de 12.1.2610 |

Para serviços, priorizar: FATSV015, 016, 019, 025, 006, 018, 027, 026, 029 e 033.

## 3. Portal Gestão de Vendas, PGV (579468339)

### 3.1 O que é e para quem

- Aplicação web responsiva, hospedada em nuvem TOTVS (AWS), para o vendedor que usa o SIGAFAT.
- Endereço: https://gestaodevendasprotheus.totvs-solucoes.com.br
- A partir do 12.1.33. Login com usuário e senha do Protheus mais o alias da empresa.
- Idiomas: português, espanhol e inglês (649301318).

### 3.2 Instalação e configuração

A página "Guia de Instalação - Interno Totvs" (718435396) não tem versão publicada. O que vale é o Guia de Referência.

| Passo | O que fazer | pageId |
|---|---|---|
| Binário e pacote | Binário de outubro/2021 ou superior; último pacote da Expedição Contínua do Faturamento, com dicionário (UPDDISTR) | 579468339 |
| Versão | O login compara a versão do RPO (MV_PGVVERS) com a do portal e bloqueia se o RPO estiver atrasado | 579468339 |
| License Server | Recomendado de 14/06/2022 ou superior | 579468339 |
| DBAccess | `UseRowStamp=1` na seção do ambiente (campo S_T_A_M_P_ usado na sincronização) | 579468339 |
| REST 2.0 | `[HTTPREST] SECURITY=1`, `[HTTPURI] PrepareIn` e `Instances` conforme licenças | 579468339, 649301318 |
| TOTVS Mingle | AppServer com IP público; pedir o alias; informar ao menos uma empresa e filial | 579468339 |
| Vendedor | A3_CODUSR ligado ao usuário (um usuário, um vendedor) | 649301318 |
| LGPD | Usuário sem os acessos 192/193 não entra | 611788134, 649301318 |
| Privilégios | Menu pela TGVA004; ações pelas rotinas MATA410, MATA415, MATA416, CRMA980, TMKA070, TMKA260, MATA010, FATA050, MATA450A. O portal não usa o menu do Protheus | vários |
| Job | Pedidos ficam na A1T e só são processados com TGVA002Job no Schedule. A página do job é rascunho (640540818) | 579772015 |
| Licença de usuário | ID 0217 (app); licenças 3004, 4001 ou 4000. No modelo INTERA, REST com Stateless (licença por demanda) | 649301318 |

Atenção de segurança: o PGV exige expor o REST à internet. Tratar com o time de infraestrutura (IP público, TLS, `SECURITY=1`, CORS). O exemplo do TDN usa `AllowOrigin=*` e SSL interno desligado.

### 3.3 Parâmetros

| Parâmetro | Função |
|---|---|
| MV_PGVBLQL | Cliente ou prospect novo nasce bloqueado (0 a 3) |
| MV_PGVRISC | Risco de crédito padrão do cliente novo |
| MV_PGVTPOP | Tipo de operação padrão (TES inteligente) |
| MV_PGVNAT | Natureza do pedido quando MV_1DUPNAT aponta para C5_NATUREZ |
| MV_PGVCSLD | Consulta de saldo do produto |
| MV_PGVLFLD | Bloqueia campos como condição de pagamento e tabela de preço |
| MV_PGVDECI | Casas decimais pelo dicionário (nativo no 12.1.2610; antes, criar; Core 1.11.11) |
| MV_PGVVERS | Versão do PGV no RPO |
| MV_PGVLOGO | URL do logotipo do PDF (alterar só pelo portal) |
| MV_GVPLFIN | Planilha financeira: botão e impostos no PDF (ex.: "1,1") |
| MV_APICCGC | Preenche cadastro pelo CNPJ (API Carol) |
| MV_ORCLIPD | Cliente padrão obrigatório para orçamento de prospect |
| MV_PAISLOC | País |
| MV_FNPCTSS, MV_SPEDURL, MV_SPEDGRV=2, MV_ESPECIE, MV_ESTADO, MV_XMLSIZE, MV_CODREG | Download de DANFE e XML |

### 3.4 Funcionalidades

| Área | O que faz | pageId |
|---|---|---|
| Indicadores (Home) | Vendas por período: até 10 anos (anual) ou 12 meses (mensal) | 581076258 |
| Meus Clientes | Cadastro completo, filtros, limite de crédito e títulos em aberto | 581864030 |
| Meus Prospects | CRUD de prospects | 790003486 |
| Meus Contatos | CRUD de contatos | 803534673 |
| Meus Pedidos | Incluir, alterar, excluir, PDF, planilha financeira, notas fiscais | 581866240 |
| Meus Orçamentos | Idem, mais Efetivar e Cancelar (versão 1.11.5) | 611788134 |
| Catálogo de Produtos | Lista ou cards com saldo e imagem por URL (até 90 caracteres) | 904049146 |
| Minhas Metas | Meta do mês, 7 dias de faturamento, top produtos (SCT) | 825918986 |
| Minhas Comissões | Usa o Smart View de comissões; até 1 ano; exporta xlsx (versão 1.12.7) | 954096547 |
| Minhas Notificações | Retorno de gravação de pedidos e orçamentos | 581078051 |
| Offline e Configurador Off-line | Até 15 clientes, 100 produtos e 15 prospects, válidos no dia; sem impostos e sem exclusão | 726531563, 727381761 |
| PDF personalizado | Seções e campos próprios (versão 1.11.3; AQ6, AQ7, AQ8) | 901969633 |
| Campos personalizados | PEs GVFLDC5, GVFLDC6, GVFLDCJ, GVFLDCK | 766947497 |
| Troca de filial | Exige vendedor vinculado na filial de destino | 579468339 |

### 3.5 Regras e limites que pesam na implantação

- Só pedido tipo N (normal). Origem gravada em C5_ORIGEM = "TGV.SALESORDER".
- Não há TES por item. O TES vem do TES inteligente (MATA089) ou do produto. Configurar isso antes.
- Cliente aparece pelo A1_VEND; pedido pelo C5_VEND1. Não há compartilhamento entre vendedores.
- Gatilhos e validações só rodam ao salvar. Não há F3 nos campos customizados.
- Só considera desconto de item; desconto de cabeçalho aparece apenas na planilha financeira.
- Na efetivação de orçamento, os obrigatórios do pedido não são validados. MV_1DUPNAT=SC5->C5_NATUREZ não se aplica; usar o PE MTA416PV.
- Minhas Metas lê só a primeira linha da meta, sem região, grupo ou produto.
- Pedido liberado, encerrado ou não sincronizado não pode ser excluído.
- Pedidos e orçamentos incluídos offline não devem ser alterados no Protheus.
- NFS-e: o portal só redireciona para o site da prefeitura. DANFE e XML valem para nota de produto, já transmitida.
- DANFE personalizada exige jobs DistMail e IPC_DISTMAIL, e configuração antes da transmissão.
- Durante rotinas exclusivas (ex.: MATA215) o portal fica indisponível.
- As páginas não citam CBS/IBS.
- A FAQ diz que telas e casas decimais não são personalizáveis. Páginas mais novas mostram PEs de campos e MV_PGVDECI.

### 3.6 Integrações, tabelas e extensões

- Integrações: REST do Protheus, TOTVS Mingle, TSS (nota), API Carol (CNPJ), Smart View (comissões).
- Tabelas próprias: A1S notificações (579771104), A1T fila de pedidos (579772015), A1V schemas (612015588), A1W campos (612015972), AQ4 e AQ5 offline (715128852, 715128971), AQ6 a AQ8 PDF.
- Tabelas do ERP: SA1, SA3, SA4, SB1, SB2, SC5, SC6, SC9, SCJ, SCK, SD2, SF2, SE1, SE3, SE4, SUS, SU5, DA0, DA1, SCT.
- Pontos de entrada: GVPRDQRY, GVBudFld, GVOrdFld, GVFINQRY, GVPCQRY, GVPCLQRY, GVCRQRY, GVCUSVEN, GVFLDC5/C6/CJ/CK, MTA416PV.
- Versão mais recente citada: 1.13.20, setembro/2026 (684340765).
- Rascunhos sem acesso: job de integrações (640540818) e schemas (640541059).

## 4. Acervo, help antigo (312162593)

Total: 268 páginas (contando a raiz 312162593). 95 têm conteúdo. 173 respondem "sem versão publicada" (rascunho sem permissão).
Das 95 com conteúdo, 63 são só o nome de um PDF antigo (boletim ou release note) ou estão vazias.

### 4.1 O que ainda é útil

- **SC9, códigos de bloqueio** (6783983) e **ordem de liberação** (6783986): ajudam no suporte a pedido travado.
- **Job FatJobNFe** (173899858 e 243638691): automatiza a exclusão da nota depois que SEFAZ ou prefeitura autorizam o cancelamento. Útil em serviços. Usa MV_CANCNFE, MV_CANNFSE e job no appserver.ini ou Schedule. Só alterar o ini com backup e autorização.
- **Contratos gerando pedido** (6783984): modelo antigo via Parceria. Para serviços recorrentes, avaliar antes o SIGAGCT.
- **Retenção de PIS/COFINS/CSLL** (312163918): explica a prioridade de alíquotas (produto, natureza, parâmetro) e os campos A1_RECPIS, A1_RECCOFI e A1_RECCSLL. Vale só para fatos até 31/12/2026. PIS e COFINS são extintos em 2027.
- **Desconto comercial x fiscal** (6076747, MV_NDESCTP).
- **CoreDash e exemplos de API** (556390256, 556399770, 556866121, 556859617): base para criar indicadores próprios. É material técnico atual, apesar de estar no Acervo.
- **Fim do Release 3** (515278963): relatórios só em TReport. Várias rotinas MATR listadas ali têm equivalente em Smart View.
- **Desoneração da folha** (561840577): só interessa a cliente enquadrado na CPRB. Conferir a regra vigente antes de usar.

### 4.2 Páginas com conteúdo

| Título | Assunto | pageId |
|---|---|---|
| Acervo - Faturamento - P12 | Visão geral antiga do módulo: ciclo, integrações, portais antigos | 312162593 |
| Cálculo da Retenção e Apuração do PIS/Cofins/CSLL e da Substituição Tributária do PIS/Cofins (SIGAFAT) | Índice dos roteiros de retenção e ST de PIS/COFINS | 312163737 |
| Nota Fiscal Paulista (SIGAFAT) | Nota Fiscal Paulista (Loja/Front Loja) | 312163928 |
| Estrutura do Faturamento (SIGAFAT) | Lista das funções do faturamento | 312163808 |
| JOB para Cancelamento de NFe e/ou NFSe (JOB FatJobNFe) | Job FatJobNFe: cancelamento de NF-e e NFS-e | 173899858 |
| Atualização de Preços -- 19286 | Atualização de preços por planilha | 6783987 |
| Desconto Comercial ou Desconto Fiscal  -- 112262 | Desconto comercial x fiscal (MV_NDESCTP) | 6076747 |
| Diferimento de ICMS-PR | Diferimento de ICMS no Paraná (2006) | 6783990 |
| Geração de Pedidos de Venda de Contratos | Geração de pedidos a partir de contratos (Parceria, MV_CONTRSR) | 6783984 |
| MTCUSTOMERSALESORDER - Serviço de consulta e atualização dos pedidos de venda | Web service MTCUSTOMERSALESORDER (pedidos, legado) | 6784008 |
| Nota Fiscal: Modelos 21 e 22 | Nota fiscal modelos 21 e 22 | 191465624 |
| O que é consignação | Conceito de consignação | 6783985 |
| Ordem de Lib. p Fat. do Pedido de Venda | Ordem de liberação: crédito antes de estoque | 6783986 |
| P12 - Desoneração da Folha de Pagamento (Faturamento) | Desoneração da folha no faturamento (CPRB, Lei 12.546) | 561840577 |
| Status para liberação Crédito e Estoque | Códigos de bloqueio de crédito e estoque na SC9 | 6783983 |
| Tratamento do tipo de rateio do desconto de indeni | Rateio do desconto de indenização (MV_TPDPIND) | 6783991 |
| Venda Compartilhada - Distribuição Centr | Venda compartilhada entre filiais via orçamento | 6783988 |
| VI - Metas de Vendas | Template de metas de vendas | 6783992 |
| VI - Pedido de Vendas | Template de carteira de pedidos | 6783993 |
| SIGAFAT0001_FatJobNFe_Para_NFSe | Job FatJobNFe para cancelar NFS-e (MV_CANNFSE) | 243638691 |
| Exemplo de uso - Serviço Gráficos de Pizza/Polar | Exemplo AdvPL: API de gráfico pizza/polar do Dashboard | 556859617 |
| Exemplo de uso - Serviço Gráficos de Barra/Linha | Exemplo AdvPL: API de gráfico barra/linha do Dashboard | 556866121 |
| Exemplo de uso - Serviço Cards | Exemplo AdvPL: API de card do Dashboard | 556399770 |
| CoreDash | Classe CoreDash (cards e gráficos customizados) | 556390256 |
| Descontinuidade dos Relatórios Formato não Personalizável - Faturamento | Fim dos relatórios Release 3 (MV_TREPORT sem efeito) | 515278963 |
| Principais Pacotes de Correção - FATURAMENTO (Microsiga Protheus) | Pacotes de correção e Expedição Contínua do Faturamento | 532654224 |
| Pacotes de Atualização - Faturamento | Pacotes de atualização do Faturamento | 532654322 |
| CHKFILE - Abertura da tabela | Ponto de entrada CHKFILE (abertura de tabela) | 6784052 |
| FT701VP - Troca de vendedor ao inicializar atendimento | Ponto de entrada FT701VP (vendedor no atendimento) | 6784580 |
| Liberação PV RastroLocalização | Liberação de pedido com rastro/localização | 6085082 |
| Roteiro Proc. Cálc. Subst. Tributária do PIS/Confis - Zona Franca de Manaus (SIGAFAT) | Roteiro: ST de PIS/COFINS na Zona Franca de Manaus | 312163763 |
| Roteiro Proc. Cálc. Retenção e Ap. PIS/Cofins/CSLL (SIGAFAT) | Roteiro: retenção e apuração de PIS/COFINS/CSLL | 312163918 |

### 4.3 Referências a PDF antigo ou vazias (63)

| Título | Assunto | pageId |
|---|---|---|
| MATA410_BRA_TQCNUK | Nota de release antiga (só o PDF) | 152799423 |
| Nota Fiscal Eletrônica - MP11 | Nota de release antiga (só o PDF) | 28574172 |
| RDMAKE_BRA_DANFEII_DANFEIII_TGAVRB | Nota de release antiga (só o PDF) | 51249589 |
| RDmake_NFESEFAZ_BRA_TGVUIP | Nota de release antiga (só o PDF) | 73074611 |
| RDmake_NFESEFAZ_BRA_TGWCPG | Nota de release antiga (só o PDF) | 73074630 |
| RDmake_NFESEFAZ_BRA_THBDRN | Nota de release antiga (só o PDF) | 73074626 |
| RDmake_NFESEFAZ_BRA_THHMX1 | Nota de release antiga (só o PDF) | 61933974 |
| RDMAKE_NSFEXmlEnv_BRA_THLEJA | Nota de release antiga (só o PDF) | 73074643 |
| Relatório Faturamento por Cliente_BRA_TH0430 | Nota de release antiga (só o PDF) | 55542235 |
| Release_Notes_BRA_TGPEXD | Nota de release antiga (só o PDF) | 73074525 |
| RN_RDmake_NFESEFAZ_BRA_THHMX1 | Nota de release antiga (só o PDF) | 63276038 |
| RDmake_NFESEFAZ_BRA_THIWB5 | Nota de release antiga (só o PDF) | 73074641 |
| RDMAKE_NSFEXml002_BRA_THHFTD | Nota de release antiga (só o PDF) | 73074635 |
| TOTVS Colaboração 2.00 | Boletim técnico antigo (só o PDF) | 167313605 |
| Reutilização da Numeração da NF BRA_TGFHKA | Boletim técnico antigo (só o PDF) | 49283705 |
| Reordenação dos Campos Município e Estado na Tabela SA4_TRNOKA | Boletim técnico antigo (só o PDF) | 189301916 |
| Relatório de Opcionais por Pedido de Venda_TGHFA8 | Sem conteúdo | 46073352 |
| Registro Auxiliar_BOL_TFAYXD | Boletim técnico antigo (só o PDF) | 54430284 |
| Observação de Encerramento Oportunidade de Vendas | Boletim técnico antigo (só o PDF) | 73074529 |
| Novas tags para controle do B2B na NFe de saída_BRA_THIWB5 | Boletim técnico antigo (só o PDF) | 73074639 |
| Nota Fiscal Eletrônica de Serviço de Estância SE_BRA_TGTEWT | Boletim técnico antigo (só o PDF) | 73074606 |
| Nota Fiscal de Serviço Eletrônica de Toledo_PR_BRA_THHFTD | Boletim técnico antigo (só o PDF) | 73074637 |
| Nota Fiscal de Serviço Eletrônica de Jacarezinho e Ivaipora_BRA_THLEJA | Boletim técnico antigo (só o PDF) | 73074646 |
| Nota Fiscal de Serviço Eletrônica de Francisco Beltrão_BRA_THLLZ0 | Boletim técnico antigo (só o PDF) | 73074649 |
| NFS-e para o Município de Ponta Grossa - PR - TFHNEG | Boletim técnico antigo (só o PDF) | 29425966 |
| NFS-e para o Município de Paulínia - SP - TETED5 | Boletim técnico antigo (só o PDF) | 29425962 |
| NFS-e para o Município de Mauá - SP_TFOBH8 | Boletim técnico antigo (só o PDF) | 44401517 |
| NFS-e para o Município de Guaratinguetá - SP - TERQTM | Boletim técnico antigo (só o PDF) | 29425960 |
| Melhoria Liberação de Pedidos_TGSVUD | Boletim técnico antigo (só o PDF) | 63276049 |
| Loja Cliente na Liberação Automática do Pedido_BRA_TGZSDZ | Boletim técnico antigo (só o PDF) | 73074527 |
| JOB para Cancelamento de NF-e (Job FatJobNFe)_THJBHP | Boletim técnico antigo (só o PDF) | 165285387 |
| Integração WMS Logix x ERP Protheus - TQPPPJ | Boletim técnico antigo (só o PDF) | 45225880 |
| Integração SIGAFAT x SIGADPR_BRA_TPOA05_TQENLN | Boletim técnico antigo (só o PDF) | 152799426 |
| Gravar arquivo local NFS-e - TFCO42 | Boletim técnico antigo (só o PDF) | 29425964 |
| Geração de DAV no Faturamento_BRA_THDEOJ | Boletim técnico antigo (só o PDF) | 63276043 |
| Envio de Nf-e de Diferimento para a SEFAZ - SP - TEONIYE | Boletim técnico antigo (só o PDF) | 29425958 |
| Desoneração da Folha de Pagamento_TFTTW2 | Boletim técnico antigo (só o PDF) | 44401469 |
| Data para Conversão Moeda na Geração da Nota Fiscal de Saida_TGSFDV | Boletim técnico antigo (só o PDF) | 51251724 |
| Criação do campo A1_IENCONT_BRA_THBDRN | Boletim técnico antigo (só o PDF) | 73074624 |
| Controle de Numeração de NFS por CNPJ_TPGNRW | Boletim técnico antigo (só o PDF) | 165285729 |
| Carta de Correção Eletrônica – CC-e - TEISSE | Boletim técnico antigo (só o PDF) | 118885974 |
| Cancelamento de NFe como Evento_TFXNFZ | Boletim técnico antigo (só o PDF) | 44401523 |
| Campo de Usuário na SC5 para Dados Complementares da NFe | Boletim técnico antigo (só o PDF) | 126714404 |
| Bloqueio de exclusão de NF de Serviços BRA_TFGTD6 | Boletim técnico antigo (só o PDF) | 49283703 |
| Artigo 271 do RICMS do PR – Cálculo de ICMS – ST - TERTQG | Boletim técnico antigo (só o PDF) | 29426959 |
| Alteração dos campos forma de pagamento_BRA_TRLGP3 | Boletim técnico antigo (só o PDF) | 185737838 |
| Adequação_NT_2013_003_BRA_THHMX1 | Boletim técnico antigo (só o PDF) | 61933971 |
| Reutilização da numeração da Nota Fiscal_TFXMF2 | Boletim técnico antigo (só o PDF) | 45221549 |
| Nota Fiscal de Serviço Eletrônica de Toledo_PR_BRA_THHF31 | Boletim técnico antigo (só o PDF) | 73074571 |
| Nota Fiscal de Serviço Eletrônica de Jacarezinho e Ivaipora_BRA_THJZDC | Boletim técnico antigo (só o PDF) | 73074575 |
| Nota Fiscal de Serviço Eletrônica de Francisco Beltrão_BRA_THLLWX | Boletim técnico antigo (só o PDF) | 73074589 |
| NFS-e para o Município de São José - SC_TFKTPH | Boletim técnico antigo (só o PDF) | 45220110 |
| FAT_BT_NFSe - Considerar os valores de retencao de PCC do titulo principal_BRA_TEYP91 | Boletim técnico antigo (só o PDF) | 47907192 |
| Edição do Campo Telefone - TFJHFE | Boletim técnico antigo (só o PDF) | 30016200 |
| Desoneração Folha - TFQOWE | Boletim técnico antigo (só o PDF) | 41354092 |
| Data para conversão Moeda na geração da NF de Saída_BRA_TFTS62 | Boletim técnico antigo (só o PDF) | 51249659 |
| Criação do parâmetro MV_IMPRET - TFRQFD | Boletim técnico antigo (só o PDF) | 41354094 |
| Campo Imp Msg Lote na tabela SF4 - P10 - TGE835 | Boletim técnico antigo (só o PDF) | 45224982 |
| Cálculo Comissão _IVA_PTG | Boletim técnico antigo (só o PDF) | 110431539 |
| Bloqueio de Exclusão de NF de Serviço para diversos Municípios - TFDVPR | Boletim técnico antigo (só o PDF) | 36308875 |
| Adequação_NT_2013_003_BRA_THFDIG | Boletim técnico antigo (só o PDF) | 63275956 |
| FCI Nota Fiscal Eletrônica_THXK20 | Boletim técnico antigo (só o PDF) | 110431290 |
| Criação do campo B5_PROTCON_BRA_TGVUIP | Boletim técnico antigo (só o PDF) | 73074615 |

### 4.4 Sem versão publicada (173; título e pageId)

- NÃO LOCALIZADOS (SIGAFAT) (340366944); sigafat (312163634); Former Invisible Topics - Not Included in TOC (SIGAFAT) (389547221); Criação da base para atendimento de Desoneração da Folha (572719405); Dashboard (569503660); Tabelas (312163815)
- xMoeda() (312163990); Utilizando a Transmissão Automática (312165361); tabelas (312165139); Tabelas (312165033); Tabelas (312165804); Tabelas (312165673)
- Tabelas (312165599); Tabelas (312166076); Sales Tax (312165757); Objetivos da NFS-e (312165991); Nota Fiscal de Adiantamento (312165777); NF-e SEFAZ (312165209)
- Log de Produtos (312165880); Imprime Remito (312165275); Impressão de CFD (312165773); Geração de CFDs - Comprovantes Fiscais Digitais (312165462); Gerando a DAPI (312165623); DIA/DS/Café - Espírito Santo (312165532)
- Comprovantes Fiscais Digitais - Fatura Eletrônica - México (312165585); Auto NF-e (312165061); Alterações nos Comprovantes Fiscais Digitais - México (312165108); Tracker Contábil (312159972); Unidades de Negócio (312163564); Transferências de Contas (312162726)
- Transferência das SCs para Compra Centralizada (312161796); Tracker Contábil (312162915); Tracker Contábil (312162994); Tracker Contábil (312162521); Tracker Contábil (312163539); Tracker Contábil (312163213)
- Tipos de Visitas (312163524); Tipos de Regra de Rodízio (312162651); Tipos de Encerramentos (312162973); Tabelas Utilizadas (312162840); Tabelas Utilizadas (312161818); Tabelas (312163416)
- Tabelas (312163645); Tabelas (312163248); Tabelas (312162809); Tabelas (312162816); Tabelas (312163340); Tabelas (312162562)
- Tabelas (312163377); Tabelas (312163019); Tabelas (312162906); Tabelas (312163336); Tabelas (312163254); Tabelas (312162662)
- Tabelas (312163131); Tabelas (312163138); Tabelas (312162909); Tabelas (312161809); Tabelas/Tecla especial (312161802); Solicitações e Liberações de Contas (CRMA020b - SIGACRM) (312163159)
- Responsáveis x Grupos de Produto (312163191); Remito de devolução (312163447); Remito de devolução (312161804); Recalcular (312162980); Rateio por centro de custo (312162720); Questões (312162803)
- Prop. Com (312162710); Programação de Visitas (312162977); Programação de Entrega (312163065); Produto fantasma (312162731); Pastas do rodapé (312163087); Pastas do rodapé (312162624)
- Parcerias (312162947); Parceiros (312163006); Parâmetros (312161816); Parâmetros (312163028); Parâmetros (312163079); Parâmetros (312163015)
- Parâmetros (312163151); Parâmetros (312162549); Parâmetros da Rotina (312163638); Parâmetros da rotina (312162691); Parâmetros da rotina (312162525); Parâmetros da rotina (312162542)
- Parametrização (312161779); Outras Ações/Agrupadores (312162897); Opção Copiar (312163656); Opção Consultar (312163109); Opção "Remessa" (312163342); Opção "Encerrar" (312163012)
- Opção "Aprovar" (312162555); Metas de Venda (312163381); Manutenção do Tipo da Regra de Rodízio (312163073); Lançamentos padronizados (312162847); Lançamentos padronizados (312163430); Lançamentos padronizados (312162513)
- Funil de Vendas (Pipeline) (312163349); Fracionamento do Fonte (312162852); faturamento (312163496); Exemplo de Regra de Rodízio (312162648); Exclusão de Visitas (312163385); Exclusão de Nota ou Orçamento (312162992)
- Documento original (312163271); Documento original (312163163); Despesas Financeiras (312162536); CRM - Int. Word (312163240); Cópia (312162694); Contas de Vendedores (312163155)
- Consultando lotes de produtos (312162733); Consultando lotes de produtos (312163258); Conexões (312162712); Composições (312162645); Componentes (FATA630 - SIGAFAT) (312163425); Cargos (312163227)
- Cadastro de Regra de Rodízio (312163652); Atualiza Orç.Serviços (312162514); Atualizações de Preços (312162982); Ativação ou Inativação de Registros (312163158); Ativação e Inativação dos Registros (312163179); Ativação e Inativação de Registros (312162527)
- Ativação e Inativação de Registros (312162552); Ativação e Inativação de Registros (312162575); Ativação e Inativação de Registros (312163443); Ativação e Inativação de Registros (312163352); Ativação e Inativação de Registros (312163392); Ativação e Inativação de Registros (312163059)
- Área de Trabalho (312163116); Apontamentos (312163090); Análise do Custo (312162820); ADL (312163273); Cadastros (Former Invisible) (389547307); Cenários de Venda (Former Invisible) (389547318)
- Cliente ERP (Former Invisible) (389547325); Cliente Usuário (Former Invisible) (389547328); Consultas (Former Invisible) (389547331); CRM - Administração de Vendas (Former Invisible) (389547338); Domínio (Former Invisible) (389547342); Firewall (Former Invisible) (389547348)
- HTTPS (Former Invisible) (389548220); Orçamentos (Former Invisible) (389548245); Proxy (Former Invisible) (389548258); Relatórios (Former Invisible) (389548284); Remitos (Former Invisible) (389548297); Segurança Avançada (Former Invisible) (389548381)
- Segurança Simplificada (Former Invisible) (389548392); Web Service (Former Invisible) (389548402); Web Services (Former Invisible) (389548409); Restrições de Visita (312163621); Regras de Bonificação Financeira (312163624); Log de Produtos (312163605)
- CNAE (312163595); Estrutura CNAE (312163598); Códigos Postais (312163582); Bairros (312163573); Prep. Docs (312159203); Fracionamento do Fonte (312159387)
- Principais Campos/Controles (312163845); Restrições de Visita (312163994); Regras de Bonificação Financeira (312163669); Opção "Processar" (312163932); Log de Produtos (312163924); CNAE (312163997)
- Estrutura CNAE (312163908); Códigos Postais (312163843); Bairros (312163682); Tracker Contábil (312159370); Tabelas (312163896); Parâmetros (312163826)
- Tabelas (312163903); Tabelas (312163744); Tabelas (312163739); Tabelas (312163851); Tabelas (312163855)

## 5. Localizações (554658960)

Total: 90 páginas. 1 raiz (554658960), 15 páginas-índice sem texto e 74 itens. São 13 países.

Nenhum item trata do Brasil. Para um cliente brasileiro, esta seção pode ser ignorada.

| País ou grupo | Itens |
|---|---|
| Argentina | 7 |
| Bolívia | 2 |
| Chile | 5 |
| Colômbia | 6 |
| Equador | 8 |
| Estados Unidos | 2 |
| México | 19 |
| Panamá | 1 |
| Paraguai | 1 |
| Peru | 2 |
| República Dominicana | 2 |
| Rússia | 1 |
| Uruguai | 6 |
| Geral (sem país) | 6 |
| Rotinas automáticas (ExecAuto) | 2 |
| Smart X (localizações) | 4 |

Páginas-índice: Argentina - Faturamento - P12 (538491942); Bolivia - Faturamento - P12 (538492039); Chile - Faturamento - P12 (538492033); Colômbia - Faturamento - P12 (571999312); Equador - Faturamento - P12 (571999230); Estados Unidos - Faturamento - P12 (639944331); México - Faturamento - P12 (571999062); Panamá - Faturamento - P12 (572007853); Paraguay - Faturamento - P12 (538492042); Perú - Faturamento - P12 (572504967); Rep Dominicana - Faturamento - P12 (594159860); Rotinas Automáticas (ExecAuto) - Localizados - Faturamento - P12 (572733587); Rusia - Faturamento - P12 (720999001); Smart X - Faturamento- Localizações (1113828831); Uruguay - Faturamento - P12 (546675526).

### Geral (sem país) (6)

- 6783989: Mudanças no comprovante fiscal digital (México).
- 721020105: Descontos em pedido e remito (ARG).
- 745752001: Restrições do TES inteligente.
- 1061159683: Geração automática de faturas (MATA468N).
- 810576202: Parâmetros do SIGAFAT localizado.
- 1108066374: Pedido com entrega futura.

### Argentina (7)

- 502445315: FCE MiPyME, Resolução 4367/18 (MATA992, MATA467N).
- 720339554: Campos obrigatórios em documentos fiscais (MATA465N, 467N, 462N).
- 736190668: NCC ligada a remito de devolução que movimenta estoque.
- 544708995: Expedição contínua.
- 824213309: Cálculo do valor contábil (MATA467N).
- 1136694768: Impressão de remitos (LAYFAT02).
- 648039456: Numeração de notas (MATA992, 467N, 465N).

### Bolívia (2)

- 719680706: Campos obrigatórios em documentos fiscais.
- 546675533: Expedição contínua.

### Chile (5)

- 990761148: Cancelamento de NCC via NDC.
- 720344202: Campos obrigatórios em documentos fiscais.
- 544709217: Manutenção da faturação (página vazia).
- 1101131914: Geração de notas (MATA468N).
- 1127258617: XML DTE 2.5.

### Colômbia (6)

- 505762013: Faturamento eletrônico com validação prévia (MATA486).
- 1018580436: Análise de crédito do pedido com impostos.
- 720342471: Campos obrigatórios em documentos fiscais.
- 976125999: Smart Schedule na fatura eletrônica (MATA486).
- 1014645745: Anexos via SOAP na fatura eletrônica.
- 235332905: Tipos de atividade econômica.

### Equador (8)

- 454434575: Assinatura da fatura eletrônica (MATA485).
- 640707514: Liquidação de compra com reembolso.
- 521652832: Transmissão de liquidação de compras (MATA486).
- 720999940: Campos obrigatórios em documentos fiscais.
- 403740984: Faturamento eletrônico (MATA486).
- 763250765: Fatura de reembolso.
- 1154527242: Liquidação de compras.
- 677040700: Transmissão de guias de remessa (provedor STUPENDO).

### Estados Unidos (2)

- 720999564: Campos obrigatórios em documentos fiscais.
- 641842065: Pré-fatura (MATA475).

### México (19)

- 1065252006: API de download de XML e PDF do CFDI.
- 309399429: CFDI 3.3, complemento de outros impostos.
- 712492056: Complemento de comércio exterior 1.1.
- 540877113: Carga da lista 69-B de emissores.
- 274330480: Fatura eletrônica CFDI 3.3.
- 720996825: Campos obrigatórios em documentos fiscais.
- 795923084: Cancelamento de fatura eletrônica fora do período.
- 633558588: CFDI com complemento Carta Porte 3.1.
- 662061403: Fatura eletrônica CFDI (guia geral).
- 829316862: Fatura eletrônica sem arquivos INI.
- 1159170245: Pedido com mercadoria amostra (MATA410).
- 847562384: Local do certificado para timbrar CFDI.
- 1054138624: Integração com o portal EdiWin.
- 1070044984: Fatura de adiantamento CFDI 4.0 (MATA467N).
- 676040825: Provedores autorizados de CFDI (PAC).
- 862609737: Reestruturação do guia CFDI (só título).
- 1061175538: EdiWin: importar pedidos para o Protheus.
- 1054138561: EdiWin: publicar e timbrar documentos.
- 1065234499: EdiWin: recuperar XML e PDF.

### Panamá (1)

- 573671292: Interface de impressão NF/NDC/NCC (só título).

### Paraguai (1)

- 719680507: Campos obrigatórios em documentos fiscais.

### Peru (2)

- 720999403: Campos obrigatórios em documentos fiscais.
- 572506041: Fatura eletrônica UBL 2.1 (MATA486).

### República Dominicana (2)

- 721000031: Campos obrigatórios em documentos fiscais.
- 593747582: Sequência de números de comprovante fiscal.

### Rússia (1)

- 720999259: Campos obrigatórios em documentos fiscais.

### Uruguai (6)

- 1113829319: Cancelamento de NCC via NDC.
- 1062873903: Download do RDMAKE.
- 720998618: Campos obrigatórios em documentos fiscais.
- 546675529: Expedição contínua.
- 1096623217: Geração do XML CFE (FISA057XML).
- 1061165017: Fatura e resguardo para Rondanet (FISA085).

### Rotinas automáticas (ExecAuto) (2)

- 6784016: ExecAuto do remito manual (MATA462N).
- 6784015: ExecAuto da nota manual (MATA467N).

### Smart X (localizações) (4)

- 1145321630: Smart X: geração de NCC para correção (MATA464).
- 1150168097: Smart X: monitor E-FACT (FISA057).
- 1154528799: Smart X: documentos eletrônicos (MATA486).
- 1154529960: Smart X: transmissão eletrônica (MATA485).

