# Menu do Módulo — Faturamento (SIGAFAT) — catálogo de estudo

Fonte: TDN, lido em 22/12/2026 (`secoes\menu-do-modulo-faturamento.md`). Foco: empresa de serviços, release 12.1.2510.
Ciclo de referência: pedido de venda → liberação → documento de saída → NFS-e → financeiro. `[pageId]` identifica a página do TDN.

## Antes de usar: limite da fonte

- São 3.065 páginas. **2.337 (76%) vieram só com o erro "página sem versão publicada".** Só 728 têm conteúdo.
- Ficam sem conteúdo aqui: NF-e SEFAZ (SPEDNFE, 370613202), NFS-e (SPEDNFSE, 370613247; FISA022, 370615130; FISA020, 312165816), TES Inteligente (MATA089, 353291892), Geração de Documentos (MATA468N, 367241171), Naturezas (FINA010) e outras.
- A página do TES (MATA080, 353279336) traz só o índice.
- Há páginas "novas" (MATA410, MATA440, MATA461, OMSA010, MATA490) e páginas antigas da mesma rotina. Elas convivem no menu.
- O que não está escrito aqui sobre NFS-e, TES e TES Inteligente precisa vir de outra fonte. Não presumi nada.

## 1. Árvore do menu

Gerada por script. "Para que serve" é o começo da primeira frase da página. "Tabelas" vem das subpáginas "Tabelas"; "—" = a fonte não lista.
`_sem versão publicada_` = a página existe no menu, mas não tem conteúdo.

- Atualizações, Consultas, Relatórios e Miscelânea: tabelas abaixo.
- Outras Ações [244447052]: não lista rotinas. Descreve ações comuns de tela (Pesquisar, Imprimir, calculadora, rastreabilidade, ajuda).
- PEV053 [6793205]: ponto de entrada antigo (Protheus 8.11) do Portal do Vendedor, solto na raiz do menu.
- Miscelânea > Arquivos Magnéticos > Instruções Normativas (MATA950, 379292712): mais de 1.000 subpáginas de arquivos fiscais por UF e município (inclui RPS e declarações de serviço de Manaus, Salvador, Fortaleza, Rio, Sorocaba, Santo André e outros). Entram como uma única linha.

### Atualizações


#### Atualizações > Itens no primeiro nível

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA461 | Documentos de Saída | Os documentos de saída são preparados para finalizar o processo de expedição das mercadorias e/ou prestação de serviços, ou seja, gera os diferentes… | SC9, SF2, SD2, SE1 (ver MATA460A) | 256317539 |
| OMSA010 | Tabelas de Preço | Permite a configuração e manutenção de uma Tabela de Preço que definirá as formas de comercialização, considerando um ou mais produtos ou condições… | DA0, DA1 | 254607623 |
| MATA490 | Manutenção de Comissão | Apresenta os registros das comissões geradas após emissão do Documento de Saída, de acordo com o conteúdo informado no Cadastro de Vendedores | SE3, SE2 | 253034743 |
| MATA440 | Liberação de Pedidos de Venda | Avaliar o Pedido de Venda como um todo, analisando uma série de fatores, tais como: | SC9, SB1, SB2, SC0, SC5, SC6 +5 | 245171768 |
| MATA410 | Pedidos de Venda | Formalizar a venda de produtos ou serviços entre as partes envolvidas (fornecedor e cliente), e desta forma estabelecer os produtos ou serviços… | ADA, AID, DGJ, SA1, SA2, SA3 +40 | 244428448 |
| MATA500 | Eliminar Resíduos | Quando um pedido de vendas é faturado parcialmente, ou seja, a nota fiscal é emitida com referência a apenas alguns produtos ou quantidade parcial… | SC6, SC5, LIY, DGJ | 306851207 |
| MATA030 | Clientes | Cliente é a entidade que possui necessidades de produtos e serviços a serem supridas pela sua empresa | SA1, SA3, SA4, SA6, SC5, SE1 +21 | 336400281 |

#### Atualizações > Integração

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA802 | Controle de Exportação | _sem versão publicada_ | — | 312165871 |
| FATA801 | Exportação Periódica para S&OP Neogrid | _sem versão publicada_ | — | 312165903 |
| FATA800 | Carga Inicial para S&OP Neogrid | _sem versão publicada_ | — | 312165327 |

#### Atualizações > Diversos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FINA280 | Faturas a Receber | _sem versão publicada_ | — | 370619638 |
| OMSM010 | Carga de Dados GFE - EAI e ESB | Essa rotina permite efetuar a carga inicial do Gestão de Frete Embarcador (SIGAGFE), quando o mesmo estiver parametrizado para estar integrado com o… | — | 370619335 |
| MATA530 | Atualização de Pagamento de Comissões | Esta rotina atualiza o pagamento das comissões de vendedores em um período selecionado, atualizando também o arquivo de manutenção de comissões com a… | SE3, SRK | 306849395 |
| MATA490 | Manutenção de Comissão | O Protheus efetua o controle de comissões, desde que predeterminados os percentuais no Cadastro de Vendedores, no Cadastro de Clientes e no Cadastro… | SE3, SE2 | 306849229 |

#### Atualizações > ACD

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| CBMONFR | Monitor RF | _sem versão publicada_ | — | 312156921 |
| ACDA180 | Controle de Tarefas | _sem versão publicada_ | — | 370616790 |
| ACDA050 | Divergências | _sem versão publicada_ | — | 370616695 |
| ACDA040 | Tipos de Embalagens | _sem versão publicada_ | — | 370616557 |
| ACDA010 | Operadores | _sem versão publicada_ | — | 370616347 |
| ACDA100 | Ordens de Separação | _sem versão publicada_ | — | 370616186 |

#### Atualizações > Cupom Fiscal

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| LOJA180 | Leitura Memória Fiscal | _sem versão publicada_ | — | 370616123 |
| LOJA170 | Leitura X | _sem versão publicada_ | — | 370615982 |
| LOJA160 | Redução Z | _sem versão publicada_ | — | 370615696 |

#### Atualizações > Nf-e e Nfs-e

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| CFGAUTONF | Auto NF-e | _sem versão publicada_ | — | 370615447 |
| FISA022 | NFS-e Municipal | _sem versão publicada_ | — | 370615130 |
| SPEDNFSE | NFS-e Municipal | _sem versão publicada_ | — | 370613247 |
| SPEDNFE | NF-e SEFAZ | _sem versão publicada_ | — | 370613202 |

#### Atualizações > Faturamento

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA750 | Envio Massivo CFDI | _sem versão publicada_ | — | 312165913 |
| FISA020 | Nota Fiscal Digital de Serviços | _sem versão publicada_ | — | 312165816 |
| U_CFDIMPR | Impressão de CFD - Comprovantes Fiscais Digitais | _sem versão publicada_ | — | 370611312 |
| MATA511A | Retornos Para Terceiros | Esta rotina tem como objetivo preparar os documentos de saída para retorno do material recebido de terceiros | — | 370611204 |
| MATA511B | Reajuste de Preços | _sem versão publicada_ | — | 306849172 |
| MATA521A | Exclusão de Documentos de Saída | Esta rotina exclui documentos de saída previamente selecionados | CDG, SD2, SF2, SF3, SF4 | 306851589 |
| MATA464 | Geração de NCC para Correção de Dados | Esta rotina permite a inclusão de Notas de Correção de Vendas | — | 312165137 |
| MATA467N | Faturamentos | A operação de adiantamento deve gerar um documento de espécie NF da mesma forma que uma venda normal | — | 370608138 |
| MATA465N | Geração de Notas de Crédito e Débito | Esta rotina permite gerar Notas de Crédito ou Débito emitidas para um cliente ou digitar Notas de Débito ou Crédito provenientes de um cliente (estas… | SB1, SD1, SF1, SD2, SF2, SF3 +5 | 306853739 |
| MATA468N | Geração de Documentos de Saída | _sem versão publicada_ | — | 367241171 |
| MATA512 | Expedições | _sem versão publicada_ | — | 367240875 |
| MATA310 | Transferências Entre Filiais | _sem versão publicada_ | — | 367239862 |
| ARGNFE | Nota via WebServer | _sem versão publicada_ | — | 312163070 |
| MATA460A | Documentos de Saída | Os documentos de saída são preparados para finalização do processo de expedição das mercadorias e/ou prestação de serviços, ou seja, gera os… | SA1, SA2, SB1, SB2, SB3, SB5 +24 | 367235891 |

#### Atualizações > Nota de Remissão

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA462R | Remito de Retorno Simbólico - Consignação | _sem versão publicada_ | — | 367235709 |
| MATA462N | Remito Manual | _sem versão publicada_ | — | 367235262 |
| MATA462DN | Remito de Devolução | _sem versão publicada_ | — | 367233655 |
| MATA462AN | Gerar Remitos | Esta rotina possibilita a geração de um remito(*) a partir dos Pedidos de Venda efetuados | — | 312163756 |

#### Atualizações > Pedidos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA430 | Controle de Reservas | Permite efetuar o controle do estoque de produtos que sejam reservados para venda | SB1, SB2, SC0 | 367231705 |
| MATA456 | Liberação de Crédito e Estoque | Permite que o crédito do cliente e estoque de produtos solicitados sejam avaliados, analisando o limite de crédito do cliente, a data de vencimento… | SA1, SB2, SC5, SC6, SC9, SE1 +3 | 306851632 |
| MATA450A | Análise de Crédito de Cliente | Realiza a análise e liberação de crédito por cliente, tornando possível liberar todos os pedidos em uma única análise de crédito, otimizando o… | AF8, SA1, SC5, SC6, SC9, SF4 +5 | 366649889 |
| MATA450 | Análise de Crédito de Pedido de Venda | A primeira avaliação que o Sistema faz na liberação de um pedido de venda é a análise de crédito do cliente | AF8, SA1, SB2, SC5, SC6, SC9 +5 | 366649441 |
| MATA469 | Cancelamento de Liberação de Pedidos de Venda | _sem versão publicada_ | — | 312162579 |
| FATA210 | Liberação por Regras | Libera pedidos de venda que foram bloqueados por Regra de Negócio, por Verbas de Vendas ou por limitação de compras (AL) | — | 306850510 |
| MATA412 | Programação de Entrega | Permite que fornecedores possam atender as montadoras de automóveis em relação ao pedido que deve ser entregue, conforme a programação solicitada… | — | 366648661 |
| MATA410 | Pedidos de Venda | O pedido é considerado peça fundamental para o faturamento da empresa, pois determina as vendas e demanda de produtos e serviços | ADA, AID, DGJ, SA1, SA2, SA3 +40 | 364914011 |
| MATA455 | Liberação de Estoque | Permite que o estoque de produtos solicitados no pedido de venda seja avaliado, analisando sua situação de bloqueio | SA1, SB1, SB2, SC5, SC6, SC9 +3 | 366650137 |
| MATA094 | Alçada de Aprovação - Pedido de Venda | O fluxo de alçadas do módulo de Faturamento restringe a manutenção dos pedidos de venda criados pela empresa aos usuários que possuem permissão para… | — | 804802719 |

#### Atualizações > Orçamentos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA416 | Aprovações de Venda | Após ter sido criado o Orçamento de Venda, por ser considerado como pré-pedido, no momento da sua baixa o Sistema automaticamente converte em efetivo… | SA1, SB1, SB2, SB3, SBG, SBH +12 | 312159907 |
| MATA415 | Orçamentos | Esta rotina possibilita a inclusão de orçamentos de venda, fornecendo ao usuário uma forma simples de negociação ou formação de preços junto aos seus… | SCJ, SCK, SCL, SB1, SA1, SE4 +3 | 364911495 |
| MATA405 | Sugestões de Orçamento | _sem versão publicada_ | — | 312162628 |
| FATA101 | Regras Blq. Margem Mínima | Esta regra quando configurada, bloqueia qualquer orçamento que possuir uma margem de contribuição menor que o definido | AIH, AII | 312162843 |

#### Atualizações > CRM - Contratos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA400 | Parcerias | Esta rotina gerencia o controle de parcerias para o processo de venda, com o objetivo de atender às seguintes situações: | ADA, ADB, NPG, NPH | 364909108 |

#### Atualizações > CRM - Int. Word

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA630 | Componentes | _sem versão publicada_ | — | 364908731 |
| FATA620 | Modelos | _sem versão publicada_ | — | 312163513 |

#### Atualizações > CRM - Simulador

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| GPRA030 | Questões | _sem versão publicada_ | — | 364906521 |
| FATA530A | Modelos | _sem versão publicada_ | — | 312163279 |
| PMSA010 | Composições | _sem versão publicada_ | — | 362459002 |
| FATA580 | Itens de Complexidade | _sem versão publicada_ | — | 312162870 |
| FATA560 | Componentes x Tarefas | _sem versão publicada_ | — | 312163148 |
| FATA550 | Tipos de Tarefas | _sem versão publicada_ | — | 312163374 |
| FATA540 | Componentes | _sem versão publicada_ | — | 362458594 |

#### Atualizações > CRM - Adm. Vendas

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA350 | Despesas Financeiras | _sem versão publicada_ | — | 362458468 |
| FATA320 | Área de Trabalho - Vendedores | Permite que o vendedor registre suas Tarefas, Programe suas visitas, Administre suas oportunidades de venda e seus prospects | — | 362457678 |
| FATA310 | Apontamentos | Aponta as visitas e contatos efetuados com clientes ou oportunidades de venda, dessa forma, possibilita registrar os custos com o atendimento | AD5, AD6, AD3, SA1, SA3, SB1 +1 | 362457545 |
| FATA300 | Oportunidades | Armazena os estágios de um processo de pré-venda em que são relacionados os fatores que determinam o sucesso de uma negociação | AD1, AD2, AD3, AD4, AC1, AC2 +15 | 362450568 |

#### Atualizações > Portal

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATA240 | Menus dos Portais | Durante a instalação do Portal Protheus pelo Assistente de Configuração TOTVSWizard, são criados os menus com as opções que estarão disponíveis nos… | AI8 | 362450296 |
| FATA220 | Usuários | Após a instalação dos Web Services e do Portal Protheus pelo Assistente de Configuração do Protheus (MP Wizard), é necessário definir os usuários que… | — | 362450213 |
| FATA230 | Web Services | Esta rotina habilita e carrega os serviços que estão no repositório, após a instalação dos WebServices e do Portal | — | 362450359 |

#### Atualizações > Venda Direta

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA805 | Cria Endereços | _sem versão publicada_ | — | 362449734 |
| MATA015 | Endereços | O cadastro de endereços trata da organização dos produtos dentro dos armazéns, determinando o lugar exato onde o produto é armazenado | — | 362449587 |
| MATA226 | Saldo por Endereço | _sem versão publicada_ | — | 361454125 |
| MATA265 | Endereçar Produtos | _sem versão publicada_ | — | 361453704 |
| LOJA802 | Redirecionamento Logístico | _sem versão publicada_ | — | 312162548 |
| MATA220 | Saldos Iniciais | Página só com índice ou tópicos | — | 361453045 |
| LOJA080 | Identificação de Lojas | _sem versão publicada_ | — | 312156610 |
| LOJA760 | Multinegociação | _sem versão publicada_ | — | 312163396 |
| LOJA801 | Sugestão de Venda | _sem versão publicada_ | — | 312163023 |
| LOJA730 | Motivos de Venda Perdida | _sem versão publicada_ | — | 312163529 |
| FRTA272C | Transferência de Movimentos de Caixa e Carteiras | _sem versão publicada_ | — | 361447302 |
| LOJA057 | Conferência de Fechamento de Caixa | _sem versão publicada_ | — | 361446557 |
| LOJA140 | Exclusão de Nota ou Orçamento | Esta rotina permite que as notas fiscais, orçamentos ou pedidos criados indevidamente no ambiente Controle de Lojas sejam excluídos | — | 361445671 |
| LOJA070 | Administradoras Financeiras | _sem versão publicada_ | — | 361445335 |
| LOJA030 | Atualizações de Preços | _sem versão publicada_ | — | 361444849 |
| LOJA121 | Estações | Neste cadastro são definidas todas as configurações pertinentes a uma estação para que seja possível a utilização de impressoras fiscais, gavetas,… | — | 361444146 |
| LOJA120 | Caixas | Esta rotina tem como objetivo personalizar os acessos e permissões que um caixa pode ter, contendo todas as suas características individuais | — | 361443460 |
| LOJA110 | Produtos | Nesta pasta são informados os dados de identificação do produto como código, tipo de produto, unidade de medida primária e secundária, entre outros… | — | 361439686 |
| FATA720 | Trocas e Devoluções | _sem versão publicada_ | — | 361437634 |
| LOJA350 | Fechar Automaticamente | Esta rotina é um assistente que realiza os processos de fechamento automático de caixa, permitindo: | — | 361437451 |
| LOJA340 | Abrir Automaticamente | Esta rotina é um assistente para abertura automática de caixa, que possibilita: | — | 361437169 |
| LOJA260 | Abertura e Fechamento de Caixa | _sem versão publicada_ | — | 361436412 |
| FATA701 | Venda Direta | Efetua a venda e emite a Nota Fiscal com controle de caixa, assim como permite a emissão de TEF e impressão da transação na Nota Fiscal | — | 361435359 |

#### Atualizações > Gestão de Contas

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| CRMA030 | Log de Transferência de Contas | Esta funcionalidade possibilita consultar o log de transferência realizada para contas contendo as principais informações das contas como: | ACH, SUS, SA1, SU5, AIN, AD1 +7 | 361434440 |
| CRMA20B | Solicitações e Liberações de Contas | Esta funcionalidade possibilita ao vendedor solicitar contas de sua equipe de vendas ou de outras equipes, para posteriormente trabalhar com a mesma,… | — | 361434429 |
| CRMA020 | Transferências de Contas | Esta funcionalidade possibilita ao vendedor transferir diretamente suas contas ou contas de vendedores subordinados a outros vendedores | — | 361434405 |

#### Atualizações > Cenários de Venda

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA325 | Publicações de Preço | Esta rotina permite a inclusão, alteração, exclusão e efetivação de uma publicação de preços, sendo todos os processos controlados, assim como,… | — | 306853144 |
| MATA318 | Revisões da Planilha | Esta rotina permite a revisão das planilhas de formação de preços dos produtos, indicando a fórmula para cada descrição de item | — | 359473194 |
| MATA317 | Itens de Precificação por Categorias X Produtos | No cadastro dos itens de precificação por produto são informados os valores dos itens de precificação, utilizando as planilhas de formação de preços | — | 359473049 |
| MATA316 | Categorias x Itens de Precificação | O Cadastro Categorias x Itens de Precificação configura uma combinação específica de itens de precificação utilizada por uma categoria de produto | — | 306853327 |
| MATA315 | Itens de Precificação | Este cadastro tem como objetivo facilitar a manutenção de itens utilizados na formação de preços, sem a necessidade de alterar diretamente a planilha… | — | 359472538 |
| FATA150 | Categorias de Produtos x Produtos | Esta rotina permite criar os vínculos entre as categorias e os produtos ou grupos de produtos, de acordo com a classificação da característica em… | — | 359471890 |
| FATA140 | Categorias de Produtos | As categorias permitem classificar os produtos e agrupá-los de acordo com uma característica comum, visa facilitar o planejamento das metas e… | ACU, ACV | 359471530 |
| FATA740 | Responsáveis x Grupos de Produto | _sem versão publicada_ | — | 359471436 |
| FATA730 | Grupos Societários | Permite cadastrar um grupo de clientes, independente do CNPJ, com permissão de compras rateando o faturamento do pedido em partes iguais totalizando… | AGT, AGU | 359469154 |
| FATA571 | Regras de Rodízio | Este cadastro permite definir as faixas de valores que serão comparadas com as faixas de valores provenientes do cadastro do Suspect ou Prospect, de… | — | 359469045 |
| FATA572 | Tipos de Regra de Rodízio | _sem versão publicada_ | — | 359468999 |
| FATA520 | Contas de Vendedores | Esta rotina permite a associação dos suspects, prospects e clientes aos respectivos vendedores, controlando a quantidade deles | ADL | 359468945 |
| FATA340 | Banco de Conhecimento | O Banco de Conhecimento do Microsiga Protheus® é um banco de informações genéricas, armazenadas em arquivos | ACB, ACC | 353292158 |
| FATA070 | Estruturas de Venda | Esta rotina permite organizar, de forma hierárquica, os grupos, representantes e Unidades de Negócio de uma estrutura | AA3, ACA, SA3 | 359468427 |
| FATA060 | Grupos de Representantes | Esta rotina define os acessos da equipe de vendas de representantes às informações de Clientes, Prospects, Pipeline, Apontamentos, Oportunidades,… | ACA, AO7, AO8, AO9, AOA | 359468038 |
| FATA510 | Unidades de Negócio | Este cadastro permite o controle das unidades de negócio da própria empresa, como: filiais, franquias e revendas | ADK, AO7, AO8, AO9, AOA | 359467731 |
| TMKA260 | Prospects | Esta rotina fornece dados para identificação de um prospect | SUS, SA1, CC3, AC8, SU5, ACH +5 | 359467475 |
| TMKA070 | Contatos | Essa rotina cadastra os contatos (pessoas) de cada entidade: Clientes, Fornecedores, Prospects, Suspects, Parceiros, Concorrentes e Transportadoras,… | AGA, AGB, SU5, SUC, SUA, ACF +6 | 358459474 |
| TMKA210 | Cargos | Este cadastro permite informar os cargos dos contatos relacionados aos Clientes, Fornecedores, Parceiros, Concorrentes, Prospects e Suspects | SUM | 358459434 |
| FATA020 | Concorrentes | Esta rotina permite cadastrar dados de concorrentes de uma empresa, tendo como objetivo fornecer subsídios para que o representante comercial elabore… | AC3, SX5, AO7, AO8, AO9, AOA | 358459206 |
| FATA040 | Tipos de Visitas | _sem versão publicada_ | — | 358459068 |
| FATA030 | Parceiros | Esta rotina permite determinar os parceiros da empresa em suas negociações ou oportunidades de vendas, tendo como objetivo principal, alavancar as… | AC4, SX5, AO7, AO8, AO9, AOA | 358458960 |
| TMKA220 | Tipos de Encerramentos | Neste cadastro são informados os motivos de encerramento dos atendimentos de telemarketing | SUN | 358458796 |
| FATA010 | Processos de Venda | Esta rotina possibilita a definição de cada tarefa de um processo de venda, atribuindo o seu percentual de contribuição para o processo como um todo… | AC1, AC2, AO7, AO8, AO9, AOA | 358457220 |
| FATA050 | Metas de Venda | Os dados deste cadastro podem ser utilizados como base para a Gerência de Vendas, pois permitem definir valores a serem atingidos até uma data, de… | SCT | 358456670 |
| FATA120 | Estruturas de Clientes | Possibilita criar estruturas de clientes, ou seja, distribuir clientes em grupos e organizá-los, de forma hierárquica | ACY, SA1 | 358456576 |
| FATA110 | Grupos de Clientes | Esta rotina permite o cadastro de grupos, com o objetivo de facilitar a identificação de clientes com características semelhantes | — | 358456486 |
| FATA160 | Restrições de Visita | Esta rotina permite a inclusão de impedimentos de visitas e/ou entregas a clientes ou grupo de clientes da estrutura de negócios | ACW | 358455801 |
| MATA700 | Previsões de Venda | _sem versão publicada_ | — | 358450562 |
| FATA200 | Movimentação de Verba | Esta rotina permite que sejam visualizados os movimentos debitados ou creditados nas verbas utilizadas na inclusão do Pedido de Venda | — | 358450365 |
| FATA190 | Verbas de Vendas | O Cadastro de Verbas de Vendas está diretamente ligado ao Cadastro de Regras de Negócio, uma vez que as regras de negócio definem as características… | — | 358449938 |
| FATA180 | Regras de Bonificação Financeira | Permite definir regras de bonificação para clientes ou grupo de clientes, ou seja, a partir de uma quantidade e um valor predefinido, o sistema… | AI1, AI2, SA1, FJU | 358449531 |
| FATA100 | Regras de Negócio | Define características padronizadas de vendas, como: tabela de preços, condição e forma de pagamento para um ou todos os clientes | ACS, ACT, ACX, ACN | 357604904 |
| FATA090 | Regras de Bonificação | Esta rotina define regras para bonificação de produtos | ACQ, ACR | 357603922 |
| FATA080 | Regras de Desconto | Permite que sejam criadas regras de descontos, aplicadas aos clientes para um produto ou grupo de produtos, de acordo com fatores pré-definidos,… | ACO, ACP, SE1, MDJ | 357603065 |
| OMSA010 | Tabelas de Preço | Essa rotina permite configurar ou manutenir uma Tabela de Preços para compor diversas formas de comercialização, considerando, para um ou diversos… | DA0, DA1 | 357601934 |
| FATA521 | Dados Técnicos | Página só com índice ou tópicos | — | 359469089 |

#### Atualizações > Cadastros

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| TMKA170 | Mídias | Esta rotina permite cadastrar as possíveis formas de veiculação dos produtos e da empresa | SUH | 357601778 |
| LOJA076 | Ações de Conferência de Fechamento de Caixa | _sem versão publicada_ | — | 357601461 |
| MATA481 | Usuários x Categorias de Pedido de Vendas | _sem versão publicada_ | — | 394216127 |
| MATA005 | Grupos de Filiais | _sem versão publicada_ | — | 357600632 |
| MATA480 | Categorias de Pedido de Vendas | Esta funcionalidade cria Categória de Pedido de Vendas, sendo vinculado para cada grupo de Usuário, restringindo a inclusão/exclusão e alteração dos… | AGR, AGS, SA1, SC5 | 394216114 |
| MATA013 | Log de Produtos | _sem versão publicada_ | — | 357600078 |
| FATA500 | CNAE | O CNAE (Classificação Nacional de Atividades Econômicas) é o instrumento de padronização nacional dos códigos de atividades econômicas e dos… | SUS, CC3, SA1, ACH, CCG | 357599157 |
| FATA501 | Estrutura CNAE | _sem versão publicada_ | — | 357599114 |
| MATA045 | M-Messenger | O Protheus permite que determinados eventos do Sistema acionem o envio de e-mails, alertando os interessados e proporcionando um ganho de velocidade… | — | 357598581 |
| CFGX019 | Fórmulas | _sem versão publicada_ | — | 357598284 |
| MATA992 | Controle de Formulários | _sem versão publicada_ | — | 312163674 |
| CTBA080 | Lançamentos Padronizados | _sem versão publicada_ | — | 356812287 |
| MATA090 | Moedas | Esta rotina permite o cadastro das taxas de moedas | SM2 | 354468896 |
| MATA545 | Pauta de Frete | _sem versão publicada_ | — | 354469538 |
| FINA010 | Naturezas | _sem versão publicada_ | — | 354469521 |
| MATA360 | Condições de Pagamento | As negociações de compras e vendas de produtos ou serviços, normalmente, se baseiam nas condições de pagamento | SE4, SEC | 354468536 |
| MATA994 | Tab.Ret., Z.Fiscal x Imp. e Exc. Fiscais | _sem versão publicada_ | — | 354467869 |
| CO_IMPC | Impostos x Alíquotas | _sem versão publicada_ | — | 354466670 |
| MATA995 | Impostos Variáveis | _sem versão publicada_ | — | 353294180 |
| MATA540 | Exceções Fiscais | Página só com índice ou tópicos | — | 353293953 |
| MATA089 | TES Tipos de Entrada e Saída Inteligente | _sem versão publicada_ | — | 353291892 |
| MATA080 | Tipos de Entrada e Saída | Página só com índice ou tópicos | — | 353279336 |
| OMSA060 | Veículos | _sem versão publicada_ | — | 353278783 |
| MATA050 | Transportadoras | Nessa rotina devem ser cadastradas as transportadoras com as quais a empresa trabalha | SA4, SX2, SX3, SIX, SX6, AIF +5 | 353277642 |
| MATA040 | Vendedores | O Cadastro de Vendedores é necessário para realizar o cálculo e controle das comissões sobre as vendas dos produtos de uma empresa, em que pode criar… | SA3, SA6, AO7, AO8, AO9, AOA | 353275602 |
| MATA070 | Bancos | _sem versão publicada_ | — | 353275215 |
| MATA370 | Produtos x Clientes | _sem versão publicada_ | — | 353275021 |
| MATA032 | Códigos Postais | _sem versão publicada_ | — | 353273731 |
| FISA010 | Municípios | _sem versão publicada_ | — | 353273663 |
| MATA031 | Bairros | _sem versão publicada_ | — | 351393190 |
| AGRA045 | Locais de Estoque | _sem versão publicada_ | — | 351392959 |
| MATA552 | Curva de Características | _sem versão publicada_ | — | 351392489 |
| MATA550 | Grades de Produtos | _sem versão publicada_ | — | 351385804 |
| MATA551 | Tabelas de Grade | _sem versão publicada_ | — | 351388766 |
| MATA180 | Complementos de Produtos | Permite manter dados adicionais sobre um produto sem alterar seu cadastro | SA5, SB1, SB5, SC7, SG2, SH1 +4 | 351384800 |
| MATA019 | Indicadores de Produtos - Modelo 2 | Permite compartilhar o cadastro de produtos entre diversas filiais | SBZ, SB1 | 351384754 |
| MATA018 | Indicadores de Produtos | O Indicador de Produtos pode ser utilizado para atender empresas que possuem várias filias no Sistema e têm dificuldade de utilizar a Tabela de… | SB1, SBZ | 351384679 |
| QIEA030 | Unidades de Medida | Nesta rotina são registradas todas as unidades de medida a serem utilizadas no Sistema | CZ9, QEK, QE6, QE7, SAH, SDB +3 | 351383736 |
| MATA035 | Grupos de Produtos | Na administração de materiais, é muito importante a classificação dos produtos segundo suas características comuns, como, por exemplo, padrões de… | SBM, CY7 | 351383265 |
| MATA010 | Produtos | O cadastro de Produtos contém as principais informações sobre produtos e serviços adquiridos, fabricados ou fornecidos pela empresa, realizando o… | AIF, SA2, SA5, SB1, SB2, SB3 +23 | 341220981 |
| FATA760 | Intermediadores | O Cadastro de Intermediadores tem como objetivo registrar no sistema o Intermediador/Marketplace | — | 593725028 |
| ESTA012 | Cadastro de características de produtos | O cadastro de Características de Produto tem como objetivo centralizar e padronizar as classificações dos produtos dentro do sistema, garantindo… | — | 1050874796 |

### Consultas


#### Consultas > Cadastros

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATC005 | Log de Produtos | _sem versão publicada_ | — | 312165187 |
| MATC090 | Nota Fiscal de Saída | A consulta aos documentos de saída gerados pelo sistema fornece ao usuário todas as informações relevantes ao pedido de venda que os gerou | — | 306849675 |
| MATC050 | Consulta de Produtos | _sem versão publicada_ | — | 370621662 |
| FINC010 | Posição de Clientes | Essa rotina foi ajustada para atender a Lei Geral de Proteção de Dados (Lei n° 13.70), sendo que alguns campos que apresentam informações… | SE1, SF2 | 370621592 |
| LERDA | Consulta Genérica | _sem versão publicada_ | — | 370621054 |

#### Consultas > CRM - Adm de Vendas

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATC020 | Área de Trabalho | O objetivo é disponibilizar na interface de consulta o Funil de Vendas pela inclusão do componente gráfico do tipo FUNIL tornando-o gráfico padrão na… | — | 371622958 |
| FATC010 | Funil de Venda - Pipeline | O Funil de Vendas permite a visualização, por meio de gráficos, do andamento dos processos de venda cadastrados, utilizando como base as oportunidades | — | 341226439 |

#### Consultas > Rentabilidade

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA851 | Rentabilidade por Produtos | É possível consultar os dados do produto cadastrado (Cód | AIH, AII | 312165316 |
| MATA852 | Rentabilidade por Produto e Pedido | Esta rotina permite a visualização de um Pedido de Venda com as informações de rentabilidade (custo, lucro, margem e markup) | AIH, AII | 312165198 |
| MATA853 | Rentabilidade por Vendedor | A consulta de Rentabilidade de Pedidos permite a análise detalhada do desempenho financeiro das vendas realizadas, segmentadas por Vendedor e por… | AIH, AII | 312165046 |

### Relatórios


#### Relatórios > Imprimir Nota

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| U_NFLOC | Imprime Remito | _sem versão publicada_ | — | 371624434 |
| U_FAC | Nota Fiscal RdMake | _sem versão publicada_ | — | 306849416 |
| U_FACDOM | Nota Fiscal RDMake | _sem versão publicada_ | — | 312165618 |
| U_FACCOS | Nota Fiscal RDMake | _sem versão publicada_ | — | 312164986 |

#### Relatórios > Cadastros

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR010 | Produtos | Apresenta todos os dados inerentes aos produtos cadastrados onde, a partir das informações apresentadas, é possível avaliar como deve ser realizado o… | — | 371625843 |
| MATR020 | Clientes | Apresenta, além das informações relativas ao Cadastro de Clientes, os dados atualizados nas movimentações financeiras e os dados dos documentos de… | SA1 | 371625983 |
| MATR050 | Vendedores | Apresenta a relação completa do Cadastro de Vendedores | SA3 | 306849483 |
| MATR035 | Condições de Pagamento | _sem versão publicada_ | — | 371626301 |
| MATR070 | Bancos | _sem versão publicada_ | — | 371626454 |
| MATR036 | Grupos de Produtos | _sem versão publicada_ | — | 415724083 |
| MATR071 | Entidade Bancária | _sem versão publicada_ | — | 312165025 |
| MATR089 | TES Inteligente | Página só com índice ou tópicos | SFM | 306849466 |
| MATR081 | Tipos de Entrada e Saída | _sem versão publicada_ | — | 372542826 |
| MATR181 | Complementos de Produtos | _sem versão publicada_ | — | 372542551 |
| MATR370 | Produtos x Clientes | _sem versão publicada_ | — | 372542642 |
| MATR904 | Impostos Variáveis | _sem versão publicada_ | — | 372542788 |
| MATR060 | Transportadoras | Apresenta os dados do Cadastro de Transportadoras, segundo parâmetros solicitados pelo usuário | SA4 | 306858346 |
| MATR960 | Grades de Produtos | _sem versão publicada_ | — | 372543625 |
| MATR018 | Indicadores de Produtos | _sem versão publicada_ | — | 372544435 |
| MATR005 | Log de Produtos | _sem versão publicada_ | — | 372544630 |

#### Relatórios > Impostos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR999 | Sales Tax | _sem versão publicada_ | — | 372544824 |

#### Relatórios > Orçamentos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR025 | Sugestões de Orçamento | Apresenta a relação das sugestões de orçamentos para vendas, por produto, de acordo com a parametrização adotada | SB1, SBG, SBH | 312165749 |
| MATR615 | Instruções de Montagem | _sem versão publicada_ | — | 312165510 |
| MATR605 | Relação de Orçamentos | Este relatório apresenta a relação dos orçamentos de vendas, de acordo com a parametrização adotada pelo usuário | — | 312158658 |

#### Relatórios > Vendas

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR530 | Visitas | _sem versão publicada_ | — | 306849994 |
| MATR600 | Pedido de Venda x Clientes | Por meio deste relatório é possível avaliar os totais em pedidos de venda emitidos por vendedor em determinado período, por Cliente | — | 306849706 |
| MATR610 | Pedido de Venda x Produtos | Avalia os totais em pedidos de venda emitidos por vendedor e por produto em determinado período | — | 306853924 |
| MATR680 | Pedidos não Entregues | Apresenta a relação dos pedidos que não foram entregues aos clientes e relaciona a data de entrega, a quantidade pedida (entregue e pendente),… | — | 306853375 |
| MATR690 | Disponibilidades | _sem versão publicada_ | — | 306849305 |
| MATR620 | Pedidos por Produtos | Possibilita avaliar os totais em pedidos de venda emitidos por vendedor e por produto em determinado período | — | 306853021 |
| MATR465 | Notas de Crédito | _sem versão publicada_ | — | 312165234 |
| MATR700 | Pedidos a Faturar | Apresenta a relação dos pedidos de venda a serem faturados | — | 306853621 |
| MATR720 | Minuta de Faturamento | Permite a emissão da minuta de faturamento dos documentos de saída gerados, relacionando os produtos para a transportadora | — | 306849863 |
| MATR730 | Pré-nota | Permite a emissão da confirmação dos produtos faturados, relacionados a um pedido de venda, apresentando todas as características do pedido, tais… | — | 306849721 |
| MATR650 | Notas Fiscais por Transportadora | Permite a apresentação das notas fiscais emitidas em determinado período, com suas respectivas quantidades, clientes, valor e peso bruto, por ordem… | — | 306853018 |
| MATR790 | Romaneio de Transporte / Despacho | Este relatório apresenta o romaneio de transportadora para Expedição e Armazém, conforme parametrização do usuário | — | 306853445 |
| MATR795 | Pedidos com Grade | Apresenta a quantidade de produtos em grade lançados nos pedidos de venda e faturados, conforme parametrização do usuário | — | 306849589 |
| MATR785 | Listas de Preços x Cliente | Este relatório permite a emissão da lista de preços dos produtos cadastrados, fazendo uma relação entre os clientes, conforme parametrização do… | — | 306853608 |
| MATR755 | Pick-List de Faturamento | _sem versão publicada_ | — | 306852993 |
| MATR777 | Pick List | _sem versão publicada_ | — | 372553966 |
| MATRAR3 | Livro Viajantes | _sem versão publicada_ | — | 312165561 |
| MATR185 | Relatório Carta de Correção | Esta rotina gera e imprime a carta de correção de uma determinada nota fiscal, seja ela de saída ou de entrada, apresentando todas as irregularidades… | SF1, SF2, SA1, SA2 | 372554228 |
| MATR760 | Planilha de Reajuste | Este relatório permite a emissão da planilha de reajuste, caso haja reajuste de preços e a utilização da rotina específica, conforme parametrização… | SA1, SD2, SE4, SF2 | 306849541 |
| MATR325 | Relatório de Histórico de Preços | Essa rotina tem o objetivo de possibilitar um relatório detalhado das alterações de preço efetuadas com base nas informações provenientes da Pré… | ACU, ACV, SAX, SAY, SB1 | 396659154 |

#### Relatórios > Faturamento

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR898 | Pedidos de Vendas | Tem a finalidade de gerar relatório com o Status de Categoria de Pedido de Vendas | AGR, AGS, SA1, SC5 | 312163823 |
| MATR540 | Comissões | Apresenta, por vendedor, as comissões calculadas e geradas, de acordo com a rotina de cálculo das comissões | SA3, SE3, SE1 | 306853350 |
| MATR550 | Notas Fiscais | Este relatório apresenta a relação das notas fiscais geradas pelo Sistema em determinado período, totalizando por cliente os dados principais, como… | SA1, SB1, SD2, SF2, SF4, VCB | 306849562 |
| MATR465 | Notas de Crédito | _sem versão publicada_ | — | 372555141 |
| MATR560 | Estatística de Venda por Prazo de Pagamento | Esta rotina permite a emissão de relatório de faturamento por ordem de prazo de pagamento, em que, a partir de um período predeterminado, pode ser… | — | 306853862 |
| FATR120 | Faturamento Real por Agrupador | O relatório de faturamento real por agrupador emite uma relação com uma visão gerencial de todo o faturamento e seus cancelamentos/descontos, dia a… | SF2, SD2, SF1, SD1, SA1, SBM +2 | 312165303 |
| FATR080 | Cancelamentos e Descontos por Agrupador | A emissão do relatório de documentos de saída cancelados e descontos visa dar suporte à área de faturamento com uma relação detalhada, item a item,… | SF1, SD1, SF2, SD2, SA1, SE1 +1 | 312165546 |
| MATR570 | Real x Previsto | Este relatório possibilita uma análise do faturamento realizado em determinado período, permitindo uma comparação com o que foi efetivamente realizado | SB1, SC4, SD2, SF2 | 306849787 |
| MATR580 | Faturamento por Vendedor/Ranking de Vendedores | Este relatório apresenta a relação de faturamento por vendedor em um período pré-determinado | SF2 | 306850066 |
| MATR590 | Faturamento por Cliente | Este relatório possibilita uma análise do faturamento da empresa por cliente, permitindo também avaliar as vendas por Estado ou por valor, em um… | SA1, SF2, VCB | 306853075 |
| MATR780 | Faturamento por Cliente x Quantidade de Produtos | Este relatório apresenta uma estatística de vendas de Clientes com relação aos produtos por eles adquiridos | SA1, SE1 | 306854732 |
| MATR640 | Duplicatas | Apresenta a relação de duplicatas emitidas pelo faturamento em determinado período, informando os seguintes parâmetros: | SA1, SE1 | 306849813 |
| MATR660 | Resumos de Venda | Possibilita avaliar o resumo das vendas efetuadas em um determinado período, na moeda definida pela empresa, onde pode ser selecionado um intervalo… | SD2, SE1, SF2, SF4, SJ3, SX5 | 306849429 |
| MATR740 | Emissões de Notas Fiscais | _sem versão publicada_ | — | 306849401 |
| U_NFEXAMP | Nota Fiscal RDMake | _sem versão publicada_ | — | 306853912 |
| U_DUPLI | Emissões de Faturas | _sem versão publicada_ | — | 306853317 |
| MATR710 | Etiquetas de Volumes | Emite as etiquetas de identificação para as embalagens que serão despachadas | SA1, SA4, SF2 | 306853939 |
| MATR770 | Devoluções de Venda | Este relatório apresenta a relação das devoluções de vendas ocorridas em determinado período, na moeda selecionada pelo usuário e o sistema relaciona… | SA1, SD1, SE2, SF1 | 306850140 |
| MATR755 | Pick-List de Faturamento | _sem versão publicada_ | — | 306852754 |
| MATRPER1 | DAOT 2010 | _sem versão publicada_ | — | 312165679 |
| MATR765 | Curva ABC por Cliente | Este relatório apresenta a Curva ABC de Estoque, permitindo uma análise do consumo de produtos em estoque por região e por cliente, dentro de um… | SA1, SB1, SJ3 | 306849455 |
| LOJR060 | Mala Direta | _sem versão publicada_ | — | 372560967 |
| MATR681 | Informe Pedido de Venda/ Remito/ Faturamento | _sem versão publicada_ | — | 312165084 |
| MATR715 | Transferência Entre Filiais | _sem versão publicada_ | — | 312164442 |
| MATR012 | Correlações - NSU | No Relatório de Correlação, podem ser visualizados os NSUs (Números Sequenciais Únicos) e suas respectivas notas fiscais, com a seqüência das notas… | SD9, SF2, SF1, SB1 | 312165258 |

#### Relatórios > Adm. Vendas

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| FATR010 | Oportunidades | Possibilita a análise das oportunidades de vendas para prospects em um determinado período | AD1, AD3, AD2, AD4, AD9, AC1 +3 | 312166008 |
| FATR020 | Processos de Venda | Permite avaliar as características dos estágios dos processos de venda e seus respectivos percentuais de contribuição no processo como um todo | — | 312165391 |
| FATR030 | Contratos de Parceria | Apresenta a relação dos contratos de parceria de venda efetuados em período predeterminado | — | 312165535 |
| FATR040 | Despesas de Visitas | Permite avaliar as despesas ocorridas com visitas em um período estipulado | — | 312165558 |
| FATR050 | Metas x Realizado | Possibilita que seja feito um comparativo, por região, entre as metas de vendas e as vendas que de fato foram realizadas | — | 312165632 |
| FATR060 | Oportunidades x Processos de Venda | Este relatório exibe as oportunidades ativas distribuídas por estágios dentro de um processo de vendas | — | 312165877 |
| FATR070 | Propostas Comerciais | O relatório lista as propostas comerciais agrupadas por cliente, vendedor, produto ou segmento do cliente | AD1, AD2, ADY, SA1 | 312165568 |
| FATR320 | Área de Trabalho | _sem versão publicada_ | — | 312165305 |

#### Relatórios > Endereçamento

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR265 | Pick List de Endereços | _sem versão publicada_ | — | 373491587 |
| MATR275 | Kardex de Endereços | _sem versão publicada_ | — | 373491711 |

#### Relatórios > Venda Direta

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| LOJR810 | Vendas x Mídia | _sem versão publicada_ | — | 373492063 |
| LOJR740 | Vendas Perdidas | _sem versão publicada_ | — | 373492153 |
| LOJR600 | Garantia Estendida | _sem versão publicada_ | — | 373492312 |
| LOJR802 | Redirecionamento Logistico | _sem versão publicada_ | — | 373492643 |

#### Relatórios > Formatos em BIRT

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATR552 | Impressão de notas fiscais de venda no BIRT | _sem versão publicada_ | — | 373492888 |
| MATR474 | Impressão das notas fiscais a receber dos clientes no BIRT | _sem versão publicada_ | — | 373493277 |
| MATR473 | Impressão dos pedidos de venda no BIRT | _sem versão publicada_ | — | 373493370 |
| MATR472 | Impressão de remissões no BIRT | _sem versão publicada_ | — | 373493453 |
| MATR471 | Impressão das notas fiscais de crédito de clientes no BIRT | _sem versão publicada_ | — | 373493565 |

### Miscelânea


#### Miscelânea > Itens no primeiro nível

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| CFDMULTDOC | Comprovantes Fiscais Digitais - México  - Obsoleto | _sem versão publicada_ | — | 341218039 |
| MATA012 | Controle de Geração de Documentos | Esta rotina possibilita controlar a numeração das notas fiscais de saída, além de obter informações sobre o usuário, data e hora que utilizou uma… | SL1, SL2, SF2, SD2, SF1, SD1 | 341217993 |

#### Miscelânea > Arquivos Magnéticos

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA950 | Instruções Normativas | _sem versão publicada_ | — | 379292712 |

#### Miscelânea > Fechamento

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| SERASA | SERASA/Relato - BRASIL | _sem versão publicada_ | — | 312165120 |
| CTBANFS | Contabilização Off-line dos Documentos de Saída | O sistema permite que os lançamentos contábeis off-line dos pedidos de vendas e notas fiscais de saída sejam contabilizados com múltiplos processos,… | SF2 | 306853321 |
| MATA560 | Atualização de Consumo de Vendas | O objetivo é eliminar a necessidade de processos manuais demorados e, consequentemente, otimizar o tempo para dedicação a ações estratégicas.A… | — | 1012504436 |

#### Miscelânea > Ajustes

| Rotina (código) | Nome | Para que serve | Tabelas principais | pageId |
|---|---|---|---|---|
| MATA580 | Limpeza Mensal | Nesta rotina é efetuada a limpeza das tabelas de dados do ambiente Faturamento | — | 306849847 |
| MATA216 | Refazer Poder de Terceiros | _sem versão publicada_ | — | 374312981 |
| MATA215 | Refazer Acumulados | _sem versão publicada_ | — | 374312871 |

## 2. Rotinas centrais para serviços

### 2.1 Cliente — MATA030 / CRMA980 [336400281]

**Objetivo.** Cadastra o tomador. Os dados alimentam pedido, crédito, impostos e financeiro. Chave: código + loja.

**Qual fonte roda.** `MV_MVCSA1` = .T. usa CRMA980 (MVC); .F. usa MATA030 [520673220].

**Campos-chave.**
- Tipo (F, L, R, S, X): muda o cálculo de impostos [336400290].
- Recolhe ISS (`A1_RECISS`): Sim = o tomador recolhe. Se a sua empresa recolhe, marque Não e use natureza com "Calcula ISS = Sim"; o sistema gera título TX a pagar [336400295].
- Natureza (`A1_NATUREZ`): classifica o título a receber e habilita retenções [336400289].
- Vendedor, comissão, condição de pagamento, tabela de preço e conta contábil: o pedido os sugere [336400284, 336400299].
- ISS no preço: o pedido herda o campo [244428448].
- Crédito [336400297]: Risco (A libera, E sempre bloqueia, B/C/D toleram dias de atraso, Z = Serasa), limite, limite secundário, vencimento, moeda e classe.
- INSS: "Rec. INSS" + natureza "Calcula INSS" + produto "Calcula INSS" [336400295].
- Rec. PIS / Rec. Cofins / Rec. CSLL: retenções na fonte. ⚠️ pré-2027 (PIS e Cofins).

**Parâmetros** [336400319]: `MV_BLOQUEI`, `MV_CREDCLI`, `MV_LIMINCR`, `MV_MCUSTO`, `MV_PEDIDOA/B/C`, `MV_RISCOB/C/D`, `MV_ALIQISS`, `MV_DESCISS`, `MV_TPABISS`, `MV_VLRETIR`, `MV_VRETCOF` ⚠️ pré-2027, `MV_TXCOFINS` ⚠️ pré-2027, `MV_HISTTAB`, `MV_AGREG`.

**Tabelas** [336400318]: SA1, SA3, SA4, SA6, SC5, SE1, SF2, AC8, SU5, AI0 (complemento).

**Cuidados.**
- O risco vale mais que classe e limite [336400297].
- A classe bloqueia pedido acima de `MV_PEDIDOx`, mesmo com limite livre.
- Se `A1_NATUREZ` virar "não usado", ajuste `MV_1DUPNAT` [336400289].
- O ISS só abate do título quando o cliente retém, com `MV_DESCISS` = T e `MV_TPABISS` = 1 [336400295].

### 2.2 Produto (serviço) — MATA010 [341220981]

**Objetivo.** Cadastra produtos e serviços para todos os módulos.

**Campos-chave** [341231055, 244428448].
- Cód. Serv. ISS (`B1_CODISS`): base da apuração do ISS (`D2_CODISS`). O pedido permite informar ou ajustar.
- Alíquota ISS: vazia, o sistema usa `MV_ALIQISS`. A página do pedido chama o campo de `B1_ISS`; confira o nome no SX3 (o usual é `B1_ALIQISS`).
- Calcula INSS e comissão por produto.
- O ISS só calcula se o TES pedir [341231055].

**Parâmetros** [342297457]: `MV_ALIQISS`, `MV_HISTTAB`, `MV_RASTRO`, `MV_LOCALIZ`; PIS/COFINS (`MV_TXPIS`, `MV_TXCOFIN`, `MV_TPALPIS`, `MV_TPALCOF`, `MV_VRETPIS`, `MV_VRETCOF`) ⚠️ pré-2027.

**Cuidados.** O "Roteiro do Cálculo de PIS/COFINS" [341221246] ⚠️ pré-2027. O Facilitador altera cadastros em massa [341221144].

### 2.3 TES — MATA080 [353279336] e TES Inteligente — MATA089 [353291892]

**Fonte incompleta.** MATA080 tem só o índice. MATA089 não tem conteúdo. O que as outras páginas dizem:

- O TES define estoque, duplicata e impostos (ICMS, IPI, ISS, PIS, COFINS) [244428448].
- Campos citados para serviço: `F4_ISS` (calcula ISS), `F4_LFISS` (livro de ISS) [244428448]; "Pagto Imposto" (dentro/fora do município), Código do ISS e Livro Fiscal = S [306851799].
- TES Inteligente: o campo "Tp. Operação" do item preenche `C6_TES` [244428448].
- Cópia de pedido e retorno usam campos próprios de devolução no TES.

**Cuidado.** A página do pedido explica `F4_ISS` de forma ambígua ("Sim quando a empresa não é responsável pelo recolhimento"). O `F4_ISS` manda calcular o imposto; quem recolhe sai de `A1_RECISS`, do pedido e da natureza. Valide em teste.

### 2.4 Condição de pagamento — MATA360 [354468536]

**Objetivo.** Define parcelas, vencimentos, descontos e acréscimos.

**Campos-chave.** Tipo (1 a 9 e B) [354468640]: 1 = dias (ex.: 00,30,60); 7 = datas fixas; 8 = dias com percentuais; 9 = parcelas digitadas no pedido; B = composta. "Dias da Cond." define a data base (D, L, S, Q, F, Z) [354469305]. `E4_ACRSFIN` controla o acréscimo financeiro [354469321]. Há campo para aceitar adiantamento [354469400].

**Parâmetros** [354469425]: `MV_1DUP`, `MV_NUMPARC` (padrão 4, até 26), `MV_AGLDUPB`, `MV_DATDUPB`, `MV_DIACONT`, `MV_IPITP9`, `MV_CNCOMCP`, `MV_CNVIGCP`.

**Tabelas** [354469412]: SE4, SEC. As duas precisam do mesmo compartilhamento.

**Cuidados.** Tipo 9 com mais de 4 parcelas exige criar `C5_PARCx`/`C5_DATAx` [354469271]. Com adiantamento na condição, o documento de saída não sai sem RA vinculado [256317539].

### 2.5 Vendedores e comissões — MATA040 [353275602], MATA490 [253034743], MATA530 [306849395]

**Objetivo.** MATA040 cadastra a regra. O documento de saída gera a SE3. MATA490 faz manutenção. MATA530 paga (contas a pagar ou folha).

**Campos-chave.** % na emissão e % na baixa (somam 100) [353276630, 353276673]; bases com ICMS, ICMS-ST, IPI, frete e ISS; forma de pagamento S (financeiro, exige fornecedor), F (folha, exige matrícula) ou N [306853505]. O pedido aceita até 5 vendedores (a mesma página diz 4) [244428448].

**Base com ISS.** N = o sistema tira o ISS da base (no exemplo, 1.000 vira 950) [353277020].

**Parâmetros.** `MV_TPCOMIS` (O = on-line, B = batch), `MV_COMIDEV` [353277246].

**Tabelas.** SA3, SE3, SE2, SRK.

**Cuidados.** Só há comissão se o pedido gerar duplicata [244428448]. A comissão da baixa depende da baixa do título. O % do pedido prevalece sobre o do cadastro [253034743].

### 2.6 Tabela de preço — OMSA010 [254607623, 357601934]

**Objetivo.** Define preço por produto, faixa, região, moeda e vigência.

**Campos-chave.** Ativa/inativa, período com hora (contínuo ou recorrente), condição de pagamento, estadual/interestadual (`MV_ESTADO`), faixa de quantidade.

**Parâmetros.** `MV_ESTADO`, `MV_GRADE`, `MV_LJRETVL` (menor ou maior preço entre tabelas). No pedido: `MV_PVRECAL`, `MV_ALTPREC`, `MV_TABCENT`, `MV_NDESCTP` [520113478].

**Tabelas.** DA0 (cabeçalho), DA1 (itens).

**Cuidados.** A validade usa a data de emissão do pedido, não a data base [254607623]. A condição informada na tabela restringe o pedido. A exclusão não tem volta. Sem tabela, o preço vem do produto.

### 2.7 Regras de negócio, desconto, verba e margem

| Rotina | Função | pageId |
|---|---|---|
| FATA100 Regras de Negócio | Restringe tabela, condição, forma e desconto; bloqueia o pedido fora da regra; prevalece sobre tabela e outras regras | 357604904 |
| FATA080 Regras de Desconto | Desconto por cabeçalho ou item (percentual ou valor). Campo vazio = vale para todos | 357603065 |
| FATA090 Bonificação | Inclui item bônus com o TES de `MV_BONUSTS`; usa `MV_TPBONUS`, `MV_BONUSTD` | 357603922 |
| FATA180 / FATA190 / FATA200 | Bonificação financeira, verbas e movimentação de verba (`MV_SOMAVER`, `MV_FTRSOMA`) | 358449531, 358449938, 358450365 |
| FATA210 Liberação por Regras | Libera bloqueio de regra (azul), verba (laranja) e limite de Alagoas (`MV_LIMFTAL`) | 306850510 |
| FATA101 Margem mínima | Bloqueia orçamento (AIH, AII; `MV_LJMARGE`) | 312162843 |
| MATA094 Alçada | Aprovação do pedido por valor ou por desconto | 804802719 |

**Alçada (12.1.2410 ou superior)** [804802719].
- `MV_PVAPROV` liga o processo (grupo de aprovação); `MV_TALCFAT` = 1 (valor do pedido) ou 2 (valor do desconto).
- Status em `C5_CONAPRO` (L, B, R); grupo em `C5_APROV`.
- Ordem: alçada → regra/verba → crédito → estoque → faturar.
- Aprova o pedido inteiro, nunca item a item. Depois de criada a SC9, o estorno sai do fluxo do faturamento, não do MATA094.
- Com tipo 2, pedido sem desconto nasce liberado.

**Cuidado.** Cenário de vendas depende de `MV_LJCNVDA`. `MV_VEBLQRG` mostra o motivo do bloqueio.

### 2.8 Pedido de venda — MATA410 [244428448, 364914011]

**Objetivo.** Registra a venda de produto ou serviço. É obrigatório para o documento de saída.

**Cabeçalho.** Tipo (N, C, I, P, D, B), cliente/loja, tipo de cliente, condição, tabela, moeda, descontos 1 a 5 (em cascata: 10% + 10% = 19%), vendedores, parcelas do tipo 9, natureza, "Recolhe ISS?" e "ISS incluso".

**Itens.** Produto, quantidade, preço (`C6_PRCVEN`), preço de lista (`C6_PRUNIT`), Tp. Operação, TES (obrigatório), CFOP, armazém, entrega (`C6_ENTREG`), Cód. Serv. ISS, quantidade liberada, bloqueio (S, N, R).

**ISS e serviço.**
- "Recolhe ISS?" do pedido vence o cadastro do cliente.
- "ISS incluso" = Não soma o ISS ao total.
- O serviço precisa de código de serviço; o livro de ISS totaliza por `D2_CODISS`.

**Outras Ações úteis.** Planilha Financeira (prévia de impostos e títulos), Adiantamento (vincula RA), Rateio por centro de custo (AGG; exige `MV_RTCCFIN` e `MV_MULNATR` [659589143]), Prep. doc. saída (libera e fatura em um assistente), Copiar, Retornar, Resíduo.

**Integrações.** Contrato de venda do SIGAGCT com `MV_CNPEDVE` (F9 no cliente; gera a medição). Ordem de serviço: `MV_LIBVINC` controla edição. Intermediador: `C5_INDPRES` e `C5_CODA1U` [606649777]. Análise externa de crédito (Intellector, `MV_TIPACRD`) [364914548].

**Parâmetros.** `MV_PVRECAL`, `MV_ALTPREC`, `MV_ARREFAT`, `MV_RSDOFAT`, `MV_NUMPARC`, `MV_RATDESP`, `MV_DPDTEMI`, `MV_VEBLQRG`, `MV_CNPEDVE`, `MV_TPNRNFS`, `MV_MUDANUM`, `MV_ALIQISS`, `MV_GREGNEG`, `MV_TIPCPDT`, `MV_PEDFREZ`.

**Tabelas** [364931094]. SC5, SC6, SC9, SA1, SA2, SA3, SB1, SB2, SF4, SE4, AGG, ADA, entre outras.

**Cuidados.**
- Pedido faturado não altera nem exclui. Exclua a nota e refaça a liberação.
- Pedido liberado só exclui depois de estornar a liberação.
- A quantidade liberada no pedido pula a etapa de liberação, respeitando crédito e estoque; o campo volta a zero depois.
- Vencimento conta da entrega (`C6_ENTREG`) quando ela é informada; se for anterior à emissão, vale o texto da página [364931023] (confira em teste).
- `A410NAOREG` = pedido não gravado; investigue customização ou integração.
- `MV_PVRECAL` = .T. com `MV_ALTPREC` vazio ignora regra de desconto [520113478].

### 2.9 Liberação — MATA440, MATA450, MATA450A, MATA455, MATA456

| Rotina | Libera | pageId |
|---|---|---|
| MATA440 Liberação de Pedidos | Pedido inteiro: crédito, estoque e valor mínimo; manual ou automática | 245171768, 366649056 |
| MATA450 Crédito por pedido | Só crédito | 366649441 |
| MATA450A Crédito por cliente | Todos os pedidos do cliente | 366649889 |
| MATA455 Estoque | Só estoque; "Nova Liberação" muda quantidade e lote | 366650137 |
| MATA456 Crédito e Estoque | Os dois | 306851632 |
| MATA500 Resíduos | Grava bloqueio R no saldo (`MV_NCCRESI`) | 306851207 |
| MATA430 Reservas | Empenha estoque (SC0) | 367231705 |

**Fluxo.** Crédito primeiro. Sem crédito, o sistema não avalia estoque. Estoque só libera sem bloqueio de crédito.

**Códigos.** Crédito: 01 (limite), 04 (limite vencido), 09 (rejeição manual). Estoque: 02. WMS: 01 a 07. `C9_BLCRED`/`C9_BLEST` = 10 indica faturado [366649441, 366650137].

**Análise de crédito** [366649441]. Soma o valor em análise, títulos em aberto e pedidos em aberto. Compara com o limite vigente. Ignora frete, seguro, despesas e indenização.

**Parâmetros** [366649204, 306849151, 306851700]: `MV_BLOQUEI` (.F. desliga o bloqueio de crédito), `MV_CREDCLI` (por cliente ou loja), `MV_LIBNODP` (avalia pedido sem duplicata), `MV_LIMINCR`, `MV_MCUSTO`, `MV_BLOQCRED`, `MV_RESEST`, `MV_GRVBLQ2`, `MV_AVALEST`, `MV_ESTNEG`, `MV_GERABLQ`, `MV_TIPRES`, `MV_QEMPV`, `MV_OPLBEST`, `MV_SELLOTE`, `MV_SELPLOT`.

**Pontos de entrada.** `M455FIL` e `M456FIL` (filtro da tela).

**Tabelas.** SC9 (principal), SC5, SC6, SA1, SB2, SF4, SE1, SE5, SM2.

**Cuidados.**
- Liberação manual força o resultado e pode gerar estoque negativo. Restrinja por acesso.
- Serviço deve usar TES sem estoque. Se o TES atualizar estoque, o pedido cai em bloqueio 02.
- Rode a limpeza mensal da SC9 [366649889].
- A fonte grafa `MV_BLQCRED` e `MV_BLOQCRED`; confira no SX6.

### 2.10 Documento de saída — MATA461 [256317539] / MATA460A [367235891]

**Objetivo.** Fatura pedidos liberados. Calcula parcelas e impostos, gera SE1, atualiza estoque e pedido, grava comissão, contabiliza e escritura.

**Perguntas principais.** Filtra já emitidos, estorno (posicionado ou marcados), Aglutina Pedidos Iguais, lançamentos contábeis on-line, valor mínimo para faturar, Dt. Ref. Conversão, emitir Nota/Cupom/DAV.

**Aglutinação.** Não aglutina quando diferem tipo, reajuste, condição (ou tipo 9), transportadora ou vendedor.

**Parâmetros** [367238187, 367238705].
- `MV_RTIPFIN` e `MV_RTIPESP` (6 posições: ISS, IRRF, INSS, CSLL, Cofins, PIS) decidem se o imposto retido vai na 1ª parcela ou é rateado. Cofins e PIS ⚠️ pré-2027.
- `MV_TPNRNFS` (1 = SX5, 2 = SXE/SXF), `MV_NUMITEN` e `MV_ITEM<série>`, `MV_DEL_PVL` (depuração da SC9), `MV_TPNFISS` (tipos que calculam ISS pela natureza), `MV_ARREFAT`, `MV_TPRDSP`, `MV_CMPDEVV`.
- `MV_DCSSPD` (bloco F100) ⚠️ pré-2027.

**Reforma (IBS/CBS).** "Vinc. Nota Débito" liga NF-e de débito (pagamento antecipado, Ajuste SINIEF 49/2025) à remessa de entrega futura; grava referências em DKN. É a única página do menu que cita IBS/CBS.

**Contábil.** Lançamentos 610 (item), 620 (cabeçalho), 630/635 (exclusão). Off-line pelo CTBANFS [306849982], com `MV_OPTNFS` e `MV_CTBTHR`; ponto de entrada `CTBNFS` acrescenta campos.

**Adiantamento.** Condição com adiantamento exige RA vinculado. O sistema compensa na 1ª parcela. Só a exclusão do documento desfaz essa compensação.

**Impressão.** Exige RDMake próprio (base `NFEXAMP`). A NFS-e não está descrita nestas páginas.

**Tabelas** [367238895]. SF2, SD2, SC5, SC6, SC9, SE1, SE3, SE4, SF3, SFT, SF4, SA1, SB1, SB2, FIE.

### 2.11 Exclusão de documento de saída — MATA521A [306851589]

**Objetivo.** Estorna a nota: exclui títulos, devolve estoque e reabre o pedido para liberação.

**NF-e.** `MV_CANCNFE` = .T. habilita. A nota fica "Aguardando cancelamento" até o job (ou refresh) confirmar na SEFAZ. Negado, veja o Monitor.

**NFS-e sem estoque** [306851799].
- `MV_EXCNFS` (dias), `MV_TIPOPRZ` (1 = até o dia XX do mês seguinte; 2 = XX dias após a emissão), `MV_VLDSBT` (exige substituta). Criar por filial.
- Há regra por município (ex.: São Paulo 180 dias; Rio 30; São Bernardo 7; Belo Horizonte dia 05). A tabela é antiga: confirme a lei do município.
- Título de ISS baixado impede a exclusão, sempre.
- A página traz erros: cita "Campo Grande" no código de Brasília e "São Paulo" no de Aracaju.

**Calendário contábil.** O bloqueio do processo FAT004 testa a data base, não a data da nota [306851589].

**Tabelas** [306850634]: SF2, SD2, SF3, SF4, CDG. Parâmetros [306851552]: `MV_CANCNFE`, `MV_ESTADO`, `MV_EXCNFS`, `MV_TIPOPRZ`, `MV_VLDSBT`.

### 2.12 NF-e / NFS-e (transmissão e monitor)

Sem conteúdo: SPEDNFE [370613202], SPEDNFSE [370613247], FISA022 e subpáginas [370615130], FISA020 [312165816]. O menu mostra que FISA022 tem tópicos de instalação do TSS, certificado A1, web service e modelos ABRASF, DSFNET e arquivo único. Estude em outra fonte. O job de cancelamento e o Monitor aparecem só em [306851589]. RPS da Venda Direta (FATA701) também está sem conteúdo [361435398].

### 2.13 Contratos, orçamentos e rotinas ligadas a serviços

**Contrato de parceria — FATA400** [364909108].
- Parecido com venda para entrega futura. Aprovar gera pedido de cobrança (TES de Cobrança: duplicata S, estoque N). Remessa gera o pedido de entrega. Encerrar pode criar contrato com o saldo, sem estorno [364909214].
- `MV_PRCCTR` (preço do contrato ou da tabela), `MV_ALTCTR`, `MV_ACRSDUP` (afeta todos os pedidos).
- Itens do pedido usam `C6_CONTRAT` e `C6_ITEMCON`. Não é o contrato recorrente de serviços: para isso o menu aponta SIGAGCT.

**Orçamento — MATA415 / MATA416** [364911495, 312159907]. Orça e aprova virando pedido. `MV_ORCCOT`, `MV_ORCPGPD`, `MV_ORCLIPD`, `MV_ORCIMPR`. Tabelas SCJ, SCK, SCL.

**Oportunidade e proposta — FATA300** [362450568]. "Atualiza Orçamento de Serviços" [362454723] monta locais, RH e materiais (integra TECA740) e usa um produto aglutinador para o pedido. Encerrada como ganha, gera contrato no SIGAGCT [362454699].

**Intermediadores — FATA760** [593725028]. Cadastro para marketplace (tabela A1U).

**Retorno para terceiros — MATA511A** [370611204]. Pouco relevante para serviços.

## 3. Tabelas mais citadas

Contagem sobre as 728 páginas com conteúdo: páginas que citam o código e total de menções.

| Tabela | Páginas | Menções | O que guarda |
|---|---|---|---|
| SA1 | 44 | 48 | Clientes |
| SB1 | 37 | 43 | Produtos e serviços |
| SF2 | 27 | 36 | Cabeçalho do documento de saída |
| SF4 | 22 | 24 | TES |
| SC5 | 21 | 24 | Cabeçalho do pedido de venda |
| SD2 | 19 | 27 | Itens do documento de saída |
| SC6 | 19 | 19 | Itens do pedido |
| SE1 | 17 | 21 | Contas a receber |
| SC9 | 14 | 19 | Itens liberados e bloqueios |
| SD1 | 13 | 17 | Itens do documento de entrada |
| SF1 | 13 | 15 | Cabeçalho do documento de entrada |
| SE4 | 12 | 15 | Condições de pagamento |
| SB2 | 12 | 12 | Saldos físico e financeiro |
| AO7, AO8, AO9, AOA | 11–12 | 11–12 | Conexões entre entidades (CRM) |
| SA2 | 10 | 13 | Fornecedores |
| SA3 | 10 | 10 | Vendedores |
| SF3 | 8 | 9 | Livros fiscais |
| SX5 | 7 | 10 | Tabelas genéricas (CFOP, séries) |
| SE3 | 7 | 7 | Comissões |
| SUS | 7 | 7 | Prospects |
| SBM | 7 | 7 | Grupos de produto |
| ADL | 6 | 17 | Contas por vendedor |
| SE2 | 6 | 9 | Contas a pagar |
| AD1 | 6 | 6 | Oportunidades |
| SCJ | 5 | 5 | Orçamentos |
| DA0 | 4 | 12 | Tabela de preço (cabeçalho) |

## 4. Armadilhas e cuidados

**Fonte**
1. 76% das páginas do menu não têm conteúdo, inclusive NF-e/NFS-e e TES Inteligente.
2. Há nomes divergentes: `MV_TPRDSP` x `MV_TPRTDSP` [367238187]; `MV_VEBLQRG` x `MV_VEBLORG` [366649204]; `MV_BLOQCRED` x `MV_BLQCRED`; `MV_SELLOT` x `MV_SELLOTE` [366650279]; `MV_ALTPREC` x `MV_ALTPRECF` [520113478]. Confira no SX6.
3. Muitos exemplos são antigos (datas de 2003–2011, PIS/COFINS, locais de outros países).

**Pedido e liberação**
4. "Recolhe ISS?" no pedido sobrepõe o cliente [244428448].
5. "ISS incluso" = Não aumenta o total.
6. Sem código de serviço no produto, a apuração do ISS fica errada.
7. Pedido faturado não muda; corrija excluindo a nota.
8. Liberação manual ignora limite e estoque [366649458, 366650228].
9. Análise de crédito não soma frete, seguro, despesas nem indenização [366649441].
10. Regra de desconto com campo vazio vale para todos [357603065].
11. Regra de Negócio prevalece sobre a tabela de preço [357604904].

**Faturamento, exclusão e financeiro**
12. Condição com adiantamento sem RA não fatura [256317539].
13. `MV_RTIPFIN`/`MV_RTIPESP` mudam em que parcela entra a retenção [367238705].
14. Exclusão de NFS tem prazo por município e trava com ISS baixado [306851799].
15. NF-e cancela de forma assíncrona: job ativo e Monitor [306851589].
16. Comissão exige duplicata; a parte da baixa só nasce na baixa.
17. Alçada: estorno só antes da SC9 [804802719].
18. SE4 e SEC com o mesmo compartilhamento [354469412].
19. PIS/COFINS em cliente, produto, parâmetros e rateio: ⚠️ pré-2027. Não configure para fatos de 2027 em diante.

## Pontos de entrada citados nas rotinas centrais

`M455FIL`, `M456FIL` (filtros de liberação), `CTBNFS` (contabilização off-line), `PEV053` (Portal). Há uma seção própria de pontos de entrada em `secoes\pontos-de-entrada-faturamento.md`, fora deste catálogo.
