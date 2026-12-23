# Faturamento (SIGAFAT) no Protheus 12: resumo do núcleo

Fonte: TDN, páginas salvas em `C:\TOTVS\notas-tdn\faturamento-20261222\secoes\` (lidas em 22/12/2026). Release de referência do ambiente: 12.1.2510.

Como ler este resumo:
- `[pageId]` indica a página do TDN de onde saiu a afirmação. A lista completa está na seção 7.
- ⚠️ pré-2027: configuração ligada a PIS, COFINS ou PCC. Ela deixa de valer a partir de 01/01/2027, quando a CBS substitui o PIS/COFINS.
- O resumo não substitui a página original. Antes de configurar, confira a página e a release.

## 1. Visão do módulo e ciclo de vida

### 1.1 O que o TDN diz sobre o módulo
- O faturamento é a receita bruta de mercadorias e serviços. Ele gera documentos de saída, receita (títulos), movimentação de estoque, dados fiscais e lançamentos contábeis. [faturamento-raiz]
- A gestão cobre clientes, vendedores, carteira de pedidos, liberação automática por crédito e estoque, documentos de saída, duplicatas, reservas, comissões, minuta, reajuste de preço e estatísticas. [faturamento-raiz]
- Na emissão da nota, o sistema implanta os títulos a receber. [faturamento-raiz]
- A venda direta de caixa emite NF após a venda. Cartão passa pelo TEF, conforme o cadastro de estação. Rotinas: Resumo de Caixa, wizards de abertura e fechamento, Configuração de Senhas e Caixa. Pouco relevante para serviços. [faturamento-raiz]
- Na desoneração da folha, o faturamento grava um log DBF na pasta SYSTEM (ex.: FAT01DES082012.DBF). O log traz número, série, tipo, data, CFOP, total e NF de origem de cada item. [faturamento-raiz]
- Há portais web para cliente, vendedor e fornecedor. O acesso segue o Cadastro de Usuários. [faturamento-raiz]

### 1.2 Fluxo operacional
- O TDN oferece um fluxo sugerido, sem diagrama no texto salvo. A ordem usual que o consultor pode adotar é: cadastros (produto, TES, cliente, condição de pagamento, natureza) → pedido de venda → liberação (crédito e estoque) → documento de saída → títulos → contabilização. Esta ordem é minha leitura, não do TDN. [conceitos 312163711]
- A tecla F3 abre o sub-cadastro dentro das telas de atualização. Por exemplo, cadastra-se um TES ao atualizar o produto. A ordem é livre. [conceitos 312163711]
- Com integração total, a entrada no estoque vem de documento de entrada. Produto fabricado gera OP automática. As NFs de saída geram duplicatas a receber, as compras geram títulos a pagar, e tudo é contabilizado. [faturamento-raiz]

### 1.3 Ciclo de vida: o que foi descontinuado
- Portal do Cliente antigo (PPCL0000): sem suporte a partir da 12.1.2410. Bloqueado a partir da 12.1.2510. O substituto é a Central do Cliente. Não use em 2510. [ciclo-de-vida 821568502]
- Dezenas de relatórios matr/fatr foram descontinuados em 31/10/2024. Exemplos: matr550 (Relação de Notas Fiscais), matr720 (Minuta de Despacho), matr730 (Pré-Nota), matr540 (Comissões), matr640 (Duplicatas), fatr120 (Faturamento Real). O substituto é o Smart View, por processo. [ciclo-de-vida 817634349]
- Metas de Vendas Gerencial (consulta em SIGAFAT > Consultas) está em homologação com clientes pilotos. Exige no appserver.ini as chaves App_Environment e MultiProtocolPort=1. Metas são cadastradas em FATA050. Filtra por vendedor (CT_VEND) e região (CT_REGIAO), e ordena pelo percentual de atingimento. Tabelas: SCT, SF2, SD2, SF1, SD1. [metas-de-vendas-gerencial 856942788]
- Vídeos How To: a página está descontinuada desde 19/05/2023. A playlist substitui a lista. [videos 708108554]
- Novo controle de numeração de documentos: em homologação interna. Pré-requisito: 12.1.2610. Ver seção 4. [novo-controle 975771112]

## 2. Conceitos e configurações

### 2.1 Integração por Adapter EAI (SIGAFAT) [conceitos 341217053, 341217080, 341217088, 341217107, 341217160]
- O que é: integração entre o Protheus e outro ERP, por Web Services, TOTVS ESB e layout XML.
- Rotina: Configurador > Ambiente > Schedule > EAI (incluir). Escolhe-se a rotina, as condições de envio e recebimento, e o método.
- Agendamento: a função FWEAI roda no novo Schedule. Ela define de quanto em quanto tempo as transações pendentes são processadas.
- Monitor EAI: lista transações e eventos. Mostra o XML da mensagem e os detalhes de cada evento.
- Requisitos: TOTVS ESB no ar, Web Service Protheus no ar, adapter ou rotina cadastrada. A rotina precisa ser MVC.
- Parâmetros citados: MV_EAIURL e MV_EAIPORT. A raiz cita MV_EAIURL2 e MV_EAIWS. O TDN não bate os nomes entre as páginas. Confirme na sua release.
- Tabelas: SXH (eventos da tarefa), XX3 (transações para processamento), XX4 (Adapter EAI).
- Relevância para serviços: baixa, salvo se houver integração com outro ERP.

### 2.2 Parâmetros (Configurador)
- Parâmetros são variáveis MV_ que controlam o processamento. Alteram-se na rotina Parâmetros do Configurador (SIGACFG). Parâmetros com número após o MV_ são consultados no item "#". [faturamento-raiz; configuracoes 340367181]
- Parâmetros comuns a outros módulos valem para todos, quando alterados. [configuracoes 312163663]
- Inclusão de parâmetro novo: Configurador > Ambiente > Cadastros > Parâmetros (SX6). [configuracoes 235312018]
- Quando a lista de alíquotas de ICMS não cabe em MV_ALIQICM, cria-se MV_ALIQIC1 a MV_ALIQIC9 e divide-se o conteúdo. [configuracoes 28575074]

### 2.3 Liberação de pedido, crédito e estoque
- MV_AVALEST define como a liberação considera o estoque: 1 mantém a quantidade liberada; 2 pode ajustar a quantidade ao estoque; 3 bloqueia por estoque, mesmo com saldo. Rotinas: Liberação de Crédito, Liberação de Pedidos, Liberação de Crédito/Estoque. [faturamento-raiz]
- MV_BLOQUEI = T submete toda liberação de pedido à aprovação de crédito. [faturamento-raiz]
- MV_LIBACIM bloqueia a liberação quando a quantidade liberada supera a do pedido. [configuracoes 6784019]
- MV_FOLGAPV define a tolerância, em dias, da liberação automática em relação à data de entrega. [faturamento-raiz]
- Crédito: MV_CREDCLI (L por loja, C por cliente); MV_RISCOB, MV_RISCOC e MV_RISCOD (dias de atraso tolerados por risco); MV_PEDIDOA, B e C (limite por pedido, por classe); MV_PERMAX (percentual máximo do limite). [faturamento-raiz]
- MV_DELRES: T exclui a reserva junto com o pedido. F só muda o status para não baixada. [configuracoes 6784020]
- MV_NFS_JOB: o estoque é atualizado por job (FAXJOB) após a nota. Com o parâmetro ligado, a nota grava C9_BLEST e C9_BLCRED como "ZZ" e não pode ser excluída. Sem job, o parâmetro deve ser .F. [configuracoes 6784025]
- MV_FATTRAV: trava de registros na gravação de pedido e nota. Valores: 1 = SA1, 2 = SA2, 3 = SB2, 4 = todos. Inclusão manual pelo Configurador. Serve para reduzir serialização. Evite deadlock e não use junto com os pontos de entrada MT410TRV e M461TRV. [configuracoes 235312018; 233753699]
- MV_ALTCTR3 (padrão .F.) impede alterar o valor unitário de pedido gerado por contrato de parceria. [configuracoes 6784023]
- MV_CRDFORM lista formas de pagamento que não pontuam no SIGACRD (ex.: VA|FI). [configuracoes 6790705]

### 2.4 Numeração de documentos de saída
- MV_TPNRNFS: 1 = SX5 (tabela 01, padrão); 2 = SXE/SXF ou hardlock; 3 = SD9. Com 3, o repositório 11.80 ou superior e MV_FATGCGC = .T., a numeração passa a ser por CNPJ. [configuracoes 142804418; 142804396]
- MV_ESPECIE: espécies de documento (padrão UNI=NF;1=SPED). MV_ESPNFX5 = .T. usa a tabela SN da SX5 na geração da nota. [faturamento-raiz; novo-controle]
- O ponto de entrada CHGX5FIL resolve a tabela 01 exclusiva num SX5 compartilhado. [configuracoes 142804418]
- MV_MUDANUM permite alterar o número da NF (válido em SC com TPNRNFS=3). MV_ALTNUM define se o sistema informa, pergunta ou não permite. [faturamento-raiz]
- Detalhes do novo controle: seção 4.

### 2.5 Duplicatas, faturas e documentos de saída
- Títulos: MV_1DUP (inicial A ou 1); MV_1DUPNAT (natureza, padrão SA1->A1_NATUREZ); MV_1DUPREF (prefixo, padrão SF2->F2_SERIE; use aspas vazias para não preencher); MV_3DUPREF (prefixo de comissão, padrão COM). [faturamento-raiz; configuracoes 312163757]
- Limites: MV_MAXD (máximo de 27 parcelas no desdobramento); MV_NUMPARC (máximo de 26 parcelas na condição tipo 9); MV_DATAINF (bloqueia faturamento se o 1º vencimento for anterior à emissão, condição tipo 9). [faturamento-raiz]
- Planilha financeira do pedido: MV_DPDTEMI (T = separa por emissão; F = por data de entrega dos itens). [faturamento-raiz]
- MV_TIPCPDT define a data de entrega na cópia do pedido: 1 copia a data original; 2 usa a entrega se ela não for anterior à emissão; 3 aplica a diferença de dias entre emissão e entrega. [configuracoes 59441683]
- Layouts: duplicatas e faturas são personalizáveis em AdvPL. MV_DUPPAD e MV_NOTAPAD fixam o layout padrão de impressão. [configuracoes 312163689; faturamento-raiz]

### 2.6 ISS, IRRF, INSS e CSLL (serviços)
- ISS: MV_ALIQISS (padrão 5, alíquota do município); MV_ISS (natureza do título); MV_DIAISS (dia de vencimento, padrão 10); MV_TPNFISS (E ou S, cálculo de ISS só pela natureza); MV_DESCISS (abate o ISS do título quando o cliente recolhe); MV_TPABISS (1 = desconto na principal; 2 = título de abatimento). [faturamento-raiz]
- ISS por faixas: MV_SRVPOR define as alíquotas de retenção por tipo de isenção (T total, P parcial, N nenhuma; padrão T0P5N7). MV_RNDISS arredonda o ISS sobre o total da nota (exigência da DES de São Paulo). [faturamento-raiz]
- NFS-e: MV_LOJARPS (série do RPS, padrão RPS); MV_EXCNFS (prazo para excluir NFS-e em São Paulo, 180 dias); MV_TIPOPRZ (1 = até certo dia do mês seguinte; 2 = X dias após a emissão); MV_VLDSBT (valida substituição antes de excluir NFS-e). [faturamento-raiz]
- MV_NFEQUEB = T gera uma nota por código de serviço quando o pedido tem códigos diferentes. [faturamento-raiz]
- IRRF: MV_IRF (natureza), MV_VENCIRF (data de geração: E emissão, V vencimento, C contabilização), MV_VLRETIR (dispensa até 10,00), MV_ACMIRPJ, MV_ACMIRCR. [faturamento-raiz]
- INSS: MV_INSS (natureza), MV_VLRETIN (dispensa até 29), MV_LIMINSS (limite para pessoa física), MV_ACMINSS (data de emissão ou vencimento para acumular). [faturamento-raiz]
- CSLL: MV_CSS (natureza da contribuição social), MV_TXCSLL (alíquota padrão 1), MV_TPALCSL (origem da alíquota), MV_VRETCSL (dispensa), MV_RATCSLL (rateio na parcela). [faturamento-raiz]

### 2.7 Retenção PIS, COFINS e CSLL (PCC), com base na Lei 10.925 ⚠️ pré-2027
- Os parâmetros MV_*10925 controlam a retenção sobre títulos a receber. Exemplos: MV_BR10925 (momento: 1 na baixa, 2 na emissão); MV_AB10925 (modo: 1 pela nota, 2 pelo período); MV_BS10925 (base do cálculo); MV_MT10925 (todos os títulos ou só os que tiveram imposto retido); MV_LJ10925 (lojas do cliente considerado); MV_TD10925 (data de referência); MV_VL10925 (limite de pagamentos para dispensa, padrão 5000); MV_RF10925 (data inicial dos procedimentos). [faturamento-raiz]
- Alíquotas e rateio: MV_TPALPIS e MV_TPALCOF (origem da alíquota: natureza, produto ou parâmetro); MV_TXPIS e MV_TXCOFIN; MV_VRETPIS e MV_VRETCOF (valor mínimo); MV_RATPIS e MV_RATCOF (rateio pelas parcelas); MV_CTRETNF (contabiliza pelo imposto ou pelo valor retido). [faturamento-raiz]
- Órgão público: MV_A1M996 (campo de SA1) e MV_B1M996 (campo de SB1) identificam venda a órgão público na apuração de PIS/COFINS. [faturamento-raiz]
- O TDN descreve os parâmetros, mas não explica o processo completo de retenção nesta página. Use a página de Financeiro e a de Configurador para o fluxo.

### 2.8 Arredondamento
- Os parâmetros MV_RND* aplicam T (arredonda) ou F (trunca). Exemplo do TDN: imposto de 60,436 vira 60,44 com T e 60,43 com F. Parâmetro inexistente vale F. [configuracoes 312163974]
- Parâmetros envolvidos: MV_ARREFAT, MV_FRETMOE, MV_MOEDTIT, MV_PRCDEC, MV_RATDESP, MV_RNDISS, MV_RNDIPI, MV_RNDPIS, MV_RNDCOF, MV_RNDCSL, MV_RNDPS2, MV_RNDCF2, MV_RNDIRF, MV_RNDINS, MV_RNDICM, MV_RNDPREC, MV_RNDFUN, MV_TPRTDSP. [configuracoes 312163974]
- MV_RNDPREC maior ou igual a 3 cria nova precisão: trunca na 3ª casa antes de arredondar. MV_RNDSOBR (T) mantém a sobra da 3ª casa no truncamento. [faturamento-raiz]

### 2.9 Rateio de frete, seguro e despesas
- MV_RATDESP define a base do rateio: 1 = por valor; 2 = por peso. Formato: FR=1;SEG=1;DESP=1. [faturamento-raiz]
- MV_TPRTDSP: 1 = a despesa vale por liberação do pedido; 2 = vale pelo total do pedido. [configuracoes 312163974]
- MV_VALDESP = .T. soma despesas, frete e seguro à base de cálculo, sem rateio. [faturamento-raiz]

### 2.10 Estoque e controle de localização (baixa para serviços)
- MV_PDEVLOC define o destino do saldo ao estornar saída com localização: 0 redistribui; 1 volta à localização original; 2 pergunta. [configuracoes 6784021]
- Outros parâmetros de estoque (MV_ESTNEG, MV_LOCALIZ, MV_RASTRO, MV_SELLOTE, MV_RESAUT, MV_RESERVA) não se aplicam a serviço puro. Veja a tabela da seção 3.

### 2.11 Crédito pela SERASA (IP23)
- O serviço SerasaListen roda no servidor (MPxSRV.INI, seção [ONSTART], JOBS=SERASA). Exige MQSeries Client instalado e as variáveis SERASA* no environment. [configuracoes 312163968]
- MV_SERASA (padrão desabilitado) liga a integração. MV_SERASA1 e MV_SERASA2 são os limites para liberar automaticamente (RISKSCORING e PRINAD). MV_SERASA3 e MV_SERASA4 são os limites para bloquear. MV_SERASA5 define a periodicidade de atualização. Vale só para cliente com grau de risco Z. [configuracoes 312163968]
- Recomendação do TDN: reiniciar o server e testar primeiro em modo console. [configuracoes 312163968]

### 2.12 Funções para planilhas (Smart View e Excel)
- Funções disponíveis: Extenso, FinNatOrc, FinNatRea, FinNatPrv, Media, RecMoeda, SldBco, SldCliente, SldFornece, SldPagar, SldReceber, VlrCliente, VlrFornece e xMoeda. [configuracoes 312163865 e subpáginas]
- SldCliente com lMovSE5 = .T. calcula saldo retroativo a partir da SE5. Com .F., retorna zero para data passada. [configuracoes 312163894]
- RecMoeda com lDataReal = .T. retorna zero se não houver cotação na data. Sem ele, busca o próximo registro ou a última cotação da SM2. [configuracoes 312163900]

### 2.13 Portal Gestão de Vendas (PGV)
- MV_PGVBLQL bloqueia cliente ou prospect criado no portal (0 não bloqueia; 1 cliente; 2 prospect; 3 ambos). MV_PGVRISC define o risco padrão (A). MV_PGVNAT define a natureza padrão. MV_PGVTPOP define o tipo de operação padrão. MV_PGVCSLD habilita a consulta de saldo. MV_GVPLFIN habilita o botão de planilha financeira. [configuracoes 312163691 (P)]

### 2.14 Tabelas citadas pelo TDN
- Cadastros: SA1 (cliente), SA2 (fornecedor), SA4 (transportadora), SB1 (produto), SB2 (saldo), SA7 (amarração produto x cliente).
- Pedido e nota: SC0 (reservas), SC6 (itens do pedido), SC9 (liberações), SD1 e SD2 (itens de NF), SF1 e SF2 (cabeçalho de NF).
- Financeiro e outras: SE5 (movimentos), SM2 (cotações), SCT (metas), SD9 (controle de numeração), AZZ (espécies x séries), SN (espécies na SX5), SX5 (tabela 01), SXE e SXF (numeração), CV8 (logs), SYP (campos memo). [configuracoes; faturamento-raiz; novo-controle]
- Tabelas de EAI: SXH, XX3, XX4. [conceitos 341217172]

## 3. Parâmetros MV_ (tabela da página raiz)

Fonte: tabela de parâmetros da página raiz `[faturamento-raiz]`. Ordem do TDN, sem omissões.

- Colunas: Parâmetro | Para que serve (resumo com minhas palavras) | Padrão (conteúdo indicado no TDN; "(vazio)" quando o TDN não traz conteúdo) | Relevância para serviços.
- Relevância é minha classificação para Backoffice de serviços (NFS-e, ISS, retenções, liberação de pedido, títulos). Não é classificação do TDN.
- Contagem: 516 linhas. Alta: 60. Média: 70. Baixa: 386. Com ⚠️ pré-2027: 47. `MV_EQUBVCF` aparece duas vezes no TDN, com descrições diferentes. As duas linhas foram mantidas.
- Nas linhas de relevância baixa, a descrição é a primeira frase do TDN, encurtada. Confira a página antes de usar.
- Parâmetros que aparecem só em `configuracoes-faturamento` (sem linha na tabela da raiz): MV_2DUPNAT, MV_ALIQIC1 a MV_ALIQIC9, MV_APICCGC, MV_CMPDVNF, MV_CRDFORM, MV_EXPCFOP, MV_GVPLFIN, MV_MVCSA1, MV_NDESCTP, MV_OPORXPV, MV_ORCUVLD, MV_ORCVLD, MV_ORILOTE, MV_PGVBLQL, MV_PGVCSLD, MV_PGVNAT, MV_PGVRISC, MV_PGVTPOP, MV_PGVVERS, MV_PVAPROV, MV_TACLFAT, MV_TRFICMS. Total: 30. Os nomes de anexos PDF (ex.: MV_RELTLS, MV_PICTTEL_TFJSRX, MV_IMPRET_TFVAJ3) não são parâmetros e foram descartados.

| `MV_1DUP` | Inicialização da 1ª parcela do título (A = sequência alfa; 1 = numérica). | A | alta |
| `MV_1DUPNAT` | Natureza gravada no título gerado pelo faturamento (padrão: a do cliente). | SA1->A1_NATUREZ | alta |
| `MV_1DUPREF` | Prefixo do título gerado pelo faturamento (padrão: série da nota). | SF2->F2_SERIE | alta |
| `MV_3DUPREF` | Prefixo do título de comissão (E2_PREFIXO) gerado pela atualização de comissões. | COM | média |
| `MV_A1M996` | ⚠️ pré-2027: Campo da tabela SA1 que identifica se o cliente é Órgão Público. | (vazio) | baixa |
| `MV_AB10925` | ⚠️ pré-2027: Modo de retenção PCC para contas a receber: por nota ou pelo período. | 2 | alta |
| `MV_ACENTO` | Define se utiliza acento no SIGAADV for Windows N para compatibilizar com a versão DOS. | N | baixa |
| `MV_ACMINSS` | Data de referência (emissão ou vencimento) para acumular INSS. | 1 | alta |
| `MV_ACMIRCR` | Acumula ou não o valor mínimo do IRRF. | 1 | alta |
| `MV_ACMIRPJ` | Data de referência (emissão, vencimento ou contabilização) para acumular IR-PJ. | 1 | alta |
| `MV_ACRSDUP` | Especifica se o acréscimo financeiro será considerado independente do TES estar configurado com Gera... | .F. | baixa |
| `MV_ACTPRIN` | Atividade principal | (vazio) | baixa |
| `MV_ACTSEC` | Atividade secundária | (vazio) | baixa |
| `MV_AG10925` | ⚠️ pré-2027: Aglutina os três impostos PCC em um título só quando ocorrem juntos. | 2 | alta |
| `MV_AGDMEN` | Define se será carregada automaticamente se houver mensagem no dia. | N | baixa |
| `MV_AGENTE` | Parâmetro utilizado para localizações. | SSSSS | baixa |
| `MV_AGLDUPB` | Parâmetro utilizado na condição de pagamento tipo B. | (vazio) | baixa |
| `MV_AGLROT` | Indica se a aglutinação contábil considera ou não a rotina geradora. | N | baixa |
| `MV_AGREG` | Campo ou conteúdo agregador de liberação. | SA1->A1_AGREG | baixa |
| `MV_ALIQICM` | Define as alíquotas de ICMS utilizadas. | 0/7/12/18/25/37 | baixa |
| `MV_ALIQISS` | Alíquota de ISS usada nos serviços (conforme o município). | 5 | alta |
| `MV_ALISSB1` | Campo da tabela SB1 que será usado para indicar a alíquota usada na retenção do ISS parcial. | (vazio) | baixa |
| `MV_ALITPDP` | Informe a alíquota de processamento de Despesas Públicas - PB | 1.5 | baixa |
| `MV_ALMTERC` | Indica se o armazém é armazém de terceiros. | (vazio) | baixa |
| `MV_ALTCTR` | Indica se é possível a alteração de preços em pedidos de venda que possuem contrato de parceria, onde: 1 -... | 2 | baixa |
| `MV_ALTCTR3` | Permite ou não a alteração do Vlr. | .F. | baixa |
| `MV_ALTNUM` | Comportamento ao alterar o número da NF: informa, pergunta ou não permite. | (vazio) | média |
| `MV_ALTPED` | Permite alterar pedido de venda já faturado. | S | média |
| `MV_AMBCTEC` | Define qual ambiente da NeoGrid o TSS deve utilizar para a solução TOTVS Colaboração (1-Produção; | 2 | baixa |
| `MV_AMBICOL` | Define qual ambiente da NeoGrid o TSS deve utilizar para a solução TOTVS Colaboração (1-Produção; | 2 | baixa |
| `MV_APRAUTO` | Na transferência automática de títulos no Financeiro, selecionar se a aprovação será realizada no momento da... | .T. | baixa |
| `MV_APS` | Define integração com pacote APS externo com o Carga Máquina. | DRUMMER | baixa |
| `MV_APTPDP` | Informe a natureza financeira da TPDP - PB | TPDP | baixa |
| `MV_APURCOF` | ⚠️ pré-2027: Alíquota da COFINS na apuração: padrão ou MV_TXCOFIN. | .F. | média |
| `MV_APURPIS` | ⚠️ pré-2027: Alíquota do PIS na apuração: padrão ou MV_TXPIS. | .F. | média |
| `MV_ARGREUR` | Informe o endereço da URL para o Servidor do Webserver TSS, para o Remito Eletrônico. | (vazio) | baixa |
| `MV_ARQPROD` | Este parâmetro configura se os dados de indicadores de produto serão considerados pela tabela SB1 ou se serão... | SB1 ou SBZ | baixa |
| `MV_ARREFAT` | Arredonda (S) ou trunca (N) o total do pedido de venda. | S | média |
| `MV_ATUCOMP` | Indica se usará atualização automática para os Complementos dos Produtos Fiscais do SPED. | .F. | baixa |
| `MV_ATUSAL` | S - Atualiza saldos contábeis durante o lançamento; | S | baixa |
| `MV_ATUSI2` | Indica modo de atualização dos lançamentos contábeis O - on-line. | O | baixa |
| `MV_ATVECON` | Código de atividade econômica estadual do estabelecimento. | (vazio) | baixa |
| `MV_AUTOENT` | Indica se o Cliente usará o controle de Autorização de Entregas . | N | baixa |
| `MV_AVALCRD` | Na alteração do pedido, considera o crédito já liberado (T/F). | T | média |
| `MV_AVALEST` | Como a liberação do pedido considera o estoque (1, 2 ou 3). | 1 | média |
| `MV_AVG0140` | Liberação automática do pedido, estoque e crédito na geração da Nota Fiscal no faturamento e a indicação da... | .F. | baixa |
| `MV_B1M996` | ⚠️ pré-2027: Campo da tabela SB1 que identifica venda para Órgãos Públicos. | (vazio) | baixa |
| `MV_B1PTST` | Campo da tabela de cadastro de produto que indica o percentual a ser utilizado para definir o cálculo do... | (vazio) | baixa |
| `MV_BASERET` | Define se as reduções da base de cálculo do ICMS normal aplicam-se também à base de cálculo do ICMS solidário... | N | baixa |
| `MV_BLOQUEI` | Submete toda liberação de pedido à aprovação de crédito (T/F). | T | alta |
| `MV_BLQCRED` | Determina a execução de um bloqueio de crédito caso haja bloqueio de estoque, para não comprometer o limite... | F | baixa |
| `MV_BONUSTD` | Indica se o Sistema irá buscar regras de bonificação com condições idênticas, onde: 1 - Busca regras iguais; | 2 | baixa |
| `MV_BONUSTS` | Código do TES utilizada pelas regras de bonificação. | (vazio) | baixa |
| `MV_BORRFAT` | Habilita ou não a opção Borrar nas rotinas MATA465N e MATA467N. | (vazio) | baixa |
| `MV_BOX` | Utilizado para informar se será utilizado o espaço Combobox para listar opções cadastradas em X3_CBOX. | S | baixa |
| `MV_BR10925` | ⚠️ pré-2027: Momento do tratamento da retenção PCC: na baixa ou na emissão. | 2 | alta |
| `MV_BS10925` | ⚠️ pré-2027: Base da retenção PCC: base do imposto ou valor total do título. | 1 | alta |
| `MV_CALCVEI` | ⚠️ pré-2027: Tratamento para o cálculo da base dos impostos PIS e COFINS para veículos usados. | (vazio) | baixa |
| `MV_CANCNFE` | Habilita processo de cancelamento da NFe. | .F. | baixa |
| `MV_CANSALT` | True - efetua o salto referente ao parâmetro anterior. | (vazio) | baixa |
| `MV_CAT8309` | Utiliza portaria CAT83. | (vazio) | baixa |
| `MV_CENT` | Quantidade de casas decimais utilizadas para impressão dos valores na moeda 1. | 2 | baixa |
| `MV_CENT2` | Quantidade de casas decimais utilizadas para impressão dos valores na moeda 2. | 2 | baixa |
| `MV_CENT3` | Quantidade de casas decimais utilizadas para impressão dos valores na moeda 3. | 2 | baixa |
| `MV_CENT4` | Quantidade de casas decimais utilizadas para impressão dos valores na moeda 4. | 2 | baixa |
| `MV_CENT5` | Quantidade de casas decimais utilizadas para impressão dos valores na moeda 5. | 2 | baixa |
| `MV_CFAREC` | ⚠️ pré-2027: CFOPs que entram como receita no registro 0111 do SPED PIS/COFINS. | Vazio | média |
| `MV_CFDANUL` | Indica o diretório para onde os CFDs de notas canceladas serão movidos. | \cfd\anuladas\ | baixa |
| `MV_CFDDOCS` | Diretório onde serão gerados os cadastros xml de documentos eletrônicos transmitidos. | (vazio) | baixa |
| `MV_CFDNAF1` | Indica o padrão para formação do nome do arquivo gerado para o CFD (notas gravadas no SF1) | Lower(AllTrim(SF2->F2_ESPECIE))+'-'+Lower(AllTrim(SF2->F2... | baixa |
| `MV_CFDNAF2` | Indica o padrão para formação do nome do arquivo gerado para o CFD (notas gravadas no SF2). | Lower(AllTrim(SF1->F1_ESPECIE))+'-'+Lower(AllTrim(SF1->F1... | baixa |
| `MV_CFEREC` | ⚠️ pré-2027: CFOPs que não entram como receita no registro 0111 do SPED PIS/COFINS. | Vazio | média |
| `MV_CFIND` | Determina os CFOPs que são utilizados para produtos industrializados pela empresa. | “” | baixa |
| `MV_CHECKNF` | Verifica a situação do título (se foi transferido ou não) antes de efetuar a compensação automática. | F | baixa |
| `MV_CMPDEVC` | Indica se serão compensados automaticamente os títulos do tipo NDF - Nota de Débito ao Fornecedor (devolução... | (vazio) | baixa |
| `MV_CMPDEVV` | Compensa automaticamente as NCC de devolução de vendas. | (vazio) | média |
| `MV_CNDPLIM` | Escopo do limite inferior e superior da condição de pagamento. | 1 | média |
| `MV_CNPEDVE` | Indica se permite a geração de pedidos de venda vinculados a contratos, gerando assim a medição... | .T. | baixa |
| `MV_CNVERNF` | Verifica se existem medições em aberto ou medições sem NF vinculada. | N | baixa |
| `MV_CODMNFD` | Código de município para a Nota Fiscal Digital (NFD), se usada. | (vazio) | média |
| `MV_COFPAUT` | ⚠️ pré-2027: Indica se o valor de pauta da COFINS é o imposto (T) ou a base (F). | T | média |
| `MV_COLICMS` | Identifica em qual coluna do livro irá o restante da base deflacionada do ICMS: I - Isenta; | I | baixa |
| `MV_COLIPI` | Identifica em qual coluna do livro irá o restante da base deflacionada do IPI: I - Isenta; | I | baixa |
| `MV_COMIDEV` | Indica se haverá cálculo de comissão na baixa por Devolução, ou na Nota de Devolução. | F | baixa |
| `MV_COMP` | Caracter ASCII para compactação da impressora. | 15 | baixa |
| `MV_CONSBAR` | Quantidade de caracteres considerados no código de barras para procura no cadastro de produtos. | 15 | baixa |
| `MV_CONSGRD` | Possibilita efetuar pesquisas de produtos, considerando: 1 - Somente o código do produto. | 2 | baixa |
| `MV_CONTERC` | Permite ativar o controle do armazém de poder de terceiros, estabelecendo que todo material enviado para... | T | baixa |
| `MV_CONTNF` | Define se a numeração de notas de débito e crédito são independentes (I) ou seguem a sequencia (M) | (vazio) | baixa |
| `MV_CONTSB` | Contabilização off-line mesmo sem bater o saldo (S/N). | N | média |
| `MV_CONTSOC` | Porcentagens referentes à Contribuição Seguridade Social: 2.2 - Pessoa Física; | 2.2/2.3/2.7 | baixa |
| `MV_COTPASS` | Informe a senha de acesso ao endereço HTTP de transmissão do COT. | (vazio) | baixa |
| `MV_COTPLAN` | Informe o numero da planta para a transmissão do Remito Eletrônico COT. | (vazio) | baixa |
| `MV_COTPORT` | Informe o numero da porta para a transmissão do Remito Eletrônico COT. | (vazio) | baixa |
| `MV_COTUSER` | Informe o usuário de acesso ao endereço HTTP de transmissão do COT. | (vazio) | baixa |
| `MV_CPFNFD` | CPF de acesso à NFD, se usada. | (vazio) | média |
| `MV_CPOCONT` | Indica quais campos do pedido de venda serão bloqueados para o usuário na aprovação ou remessa do contrato de... | (vazio) | baixa |
| `MV_CPOPVEN` | Define o nome do campo onde deverá ser gravada a reprogramação da data de entrega do pedido sugerido pelo APS. | C6_SUGENTR | baixa |
| `MV_CQ` | Local (Almoxarifado) Controle de Qualidade. | 98 | baixa |
| `MV_CREDCLI` | Controle de crédito por loja (L) ou por cliente (C). | L | alta |
| `MV_CSS` | Natureza da contribuição social (CSS) retida. | CSS | média |
| `MV_CTBTHR` | Quantidade de threads na contabilização de documentos de saída. | 1 | média |
| `MV_CTRETNF` | ⚠️ pré-2027: Contabiliza as retenções pelo valor do imposto ou pelo valor retido. | 1 | alta |
| `MV_CTRLSI6` | Controla se os totais de lote serão por: D - dia; | D | baixa |
| `MV_CTVALZR` | Indica se será contabilizado quando valor 1 igual a zero ou se irá contabilizar se houver outro valor... | N | baixa |
| `MV_CUSTIMP` | Determina se o custo dos impostos das NFs complementares de importação irão gerar remitos de entrada (SD1) ou... | N | baixa |
| `MV_DAOTPER` | Acima deste valor que o cliente deve ser listado na Declaração DAOT. | 7200.00 | baixa |
| `MV_DATAATE` | Data fim de competência para digitação dos lançamentos válidos para a contabilidade. | 31/05/99 | baixa |
| `MV_DATADE` | Data início de competência para digitação dos lançamentos válidos para a contabilidade. | 01/01/98 | baixa |
| `MV_DATAFIN` | Data limite para realização de operações financeiras. | 19800101 | baixa |
| `MV_DATAFIS` | Data limite para realização de operações fiscais. | 01/01/80 | baixa |
| `MV_DATAINF` | Bloqueia faturamento se o 1º vencimento for anterior à emissão (condição tipo 9). | F | média |
| `MV_DATALOT` | Grava a última data em que ocorreu uma verificação de data de validade dos lotes. | 01/01/80 | baixa |
| `MV_DATDUPB` | Indica se a data de referência das condições de pagamento tipo B serão atualizadas a cada troca de condição... | (vazio) | baixa |
| `MV_DBSTCFR` | ⚠️ pré-2027: Indica o tratamento para retirada do valor do ICMS solidário na base do Cofins retido. | (vazio) | baixa |
| `MV_DBSTCOF` | ⚠️ pré-2027: Indica o tratamento para retirada do valor do ICMS solidário na base do COFINS quando apurado, | (vazio) | baixa |
| `MV_DBSTPIS` | ⚠️ pré-2027: Indica o tratamento para retirada do valor do ICMS solidário na base do PIS apurado. | (vazio) | baixa |
| `MV_DBSTPSR` | ⚠️ pré-2027: Indica o tratamento para retirada do valor do ICMS solidário na base do PIS retido. | (vazio) | baixa |
| `MV_DCSSPD` | Indica as séries dos documentos de saída que serão gerados no bloco F100 do SPED. | (vazio) | baixa |
| `MV_DEDBCOF` | ⚠️ pré-2027: Tributos deduzidos da base da COFINS (mesma regra do MV_DEDBPIS). | (vazio) | média |
| `MV_DEDBPIS` | ⚠️ pré-2027: Tributos deduzidos da base do PIS (I, P, S ou N). | (vazio) | média |
| `MV_DEISSBS` | ⚠️ pré-2027: ISS será descontado na base do PIS/Cofins/CSLL. | conforme IN 475/04 | baixa |
| `MV_DEL_PVL` | Indica qual tipo de depuração pode ser efetuada nos itens do pedido de venda liberados (SC9). | 3 | baixa |
| `MV_DELPVOP` | Indica se será solicitada a confirmação de exclusão de um item de pedido de venda que gerou OP, ou se... | (vazio) | baixa |
| `MV_DELRES` | Este parâmetro permite que quando a reserva seja estornada de um Pedido de Venda, ela possa ser excluída. | (vazio) | baixa |
| `MV_DELRES2` | Indica se as reservas incluídas por meio de do parâmetro MV_RESAUT podem ser excluídas após o estorno da... | (vazio) | baixa |
| `MV_DESCISS` | Se o ISS é descontado do título quando o cliente recolhe o imposto. | F | alta |
| `MV_DESCLOT` | Define se utiliza o desconto escalável nas regras de desconto. | T | baixa |
| `MV_DESCSAI` | Visualiza o preço de venda sem desconto no SD2 opção 1, ou com desconto incluído no preço; | (vazio) | baixa |
| `MV_DESPICM` | Define se o valor das despesas acessórias e do seguro devem ou não incidir sobre a base do ICMS-ST. | T | baixa |
| `MV_DESPZFPC` | ⚠️ pré-2027: Define se utiliza o valor do PIS e COFINS no cálculo do desconto da Zona Franca de Manaus. | T | baixa |
| `MV_DESZFPC` | ⚠️ pré-2027: Indica se o valor do PIS e COFINS devem ser considerados no cálculo do desconto da Zona Franca. | .T. | baixa |
| `MV_DEVCFOP` | Para NF Devolução na versão 3.10, permitido informar CFOP diferente do Anexo XI.01 da NT 2013.005.v1.03 para... | (vazio) | baixa |
| `MV_DIACONT` | Data da contra-apresentação ou parcela à vista (1 = dia atual; 2 = dia seguinte). | 2 | média |
| `MV_DIAFUN` | Dia padrão para gerar o título de FUNRURAL. | 02 | baixa |
| `MV_DIAISS` | Dia padrão de vencimento dos títulos de ISS. | 10 | alta |
| `MV_DIASPRO` | Quantidade de dias para projeção da inflação em Projeção de Moedas. | 120 | baixa |
| `MV_DIGVER` | Indica se o dígito verificador será impresso em todos os relatórios da contabilidade. | N | baixa |
| `MV_DIRDOC` | Diretório destino onde são armazenados os arquivos do Banco de Conhecimento. | \DIRDOC | baixa |
| `MV_DIRETI2` | Indica se a contabilização será direta sem utilizar Acols Sim/Não. | N | baixa |
| `MV_DIRLOG` | Diretório destino onde serão armazenados os arquivos de Log. | em branco preencha-o | baixa |
| `MV_DOCAR` | Caminho onde estão armazenados os DOTS originais SERVER | \System\WORD\DOC_AR\(exemplo) | baixa |
| `MV_DOCSCOL` | Tipos de documento que o TSS transmite à TOTVS Colaboração (ex.: 3 = NFS-e). | 0 | alta |
| `MV_DPDTEMI` | Separa a planilha financeira do pedido por emissão (T) ou por data de entrega (F). | T | média |
| `MV_DRIVER` | Driver padrão da impressora. | EPSON | baixa |
| `MV_DUPPAD` | Layout padrão de impressão da duplicata. | DUPLI.DUP | média |
| `MV_EAIGPR` | Integração com o Logix a partir dos grupos de produtos, de acordo com a tabela SBM - Grupo de Produto. | (vazio) | baixa |
| `MV_EAIURL2` | Informe o nome do canal configurado no EAI para envio a outro EAI. | (vazio) | baixa |
| `MV_EAIWS` | WSEAISERVICE | (vazio) | baixa |
| `MV_EEC0023` | Habilita a opção de alterar um Pedido de Vendas integrado através do SIGAEEC. | .F. | baixa |
| `MV_EEC0038` | Possibilita utilizar os valores de Frete/Seguro/Outras Despesas dos embarques associados ao pedido ao emitir... | .T./.F. | baixa |
| `MV_EECFAT` | Indica se está integrado com o sistema de faturamento. | F | baixa |
| `MV_EMPBN` | Indica se devem ser gerados empenhos de Ordens de Produção para componentes do tipo BN. | .F. | baixa |
| `MV_ENCHOLD` | Define a visualização da Enchoice no padrão das versões anterioresà P11 (1-Sim ou 2-Não) | 2 | baixa |
| `MV_EQUBVCF` | Armazena o valor limite para obrigatoriedade do preenchimento da cédula. | (vazio) | baixa |
| `MV_EQUBVCF` (nome repetido no TDN) | Garante a obrigatoriedade da cédula quando o valor for superior ao informado. | 0 | baixa |
| `MV_ESPECIE` | Tipos de documento (espécie) usados na emissão de notas fiscais. | UNI=NF;1=SPED | alta |
| `MV_ESPNFX5` | Usa a tabela SN (série/espécie) na geração da nota de saída. | .F. | alta |
| `MV_ESTADO` | UF da empresa, usada no cálculo de ICMS. | SP | média |
| `MV_ESTICM` | Alíquota de ICMS de cada estado. | AC17 AL17 AM17 BA17 CE17 DF17 ES17 GO17 MA17 MG18 MS17 MT... | baixa |
| `MV_ESTNEG` | Identifica se o programa de requisições manuais e o programa de transferência poderão deixar o estoque... | S | baixa |
| `MV_EXCNFS` | Prazo em dias para excluir NFS-e no município de São Paulo. | 180 | alta |
| `MV_EXERC1` | Ano de exercício contábil em aberto na moeda 1. | 1999 | baixa |
| `MV_EXERC2` | Ano de exercício contábil em aberto na moeda 2. | 1999 | baixa |
| `MV_EXERC3` | Ano de exercício contábil em aberto na moeda 3. | 1999 | baixa |
| `MV_EXERC4` | Ano de exercício contábil em aberto na moeda 4. | 1999 | baixa |
| `MV_EXERC5` | Ano de exercício contábil em aberto na moeda 5. | 1999 | baixa |
| `MV_FATCON` | Indica p limite de contas do vendedor. | (vazio) | baixa |
| `MV_FATDIST` | Define se o SIGA-DISTRIBUTION está integrado com o módulo FATURAMENTO. | N | baixa |
| `MV_FATFTPR` | Permite o faturamento de itens do Pedido de Venda com Tipo de Operação (campo C6_TPOP) igual a Previsto. | .T. | baixa |
| `MV_FATGCGC` | Controla a numeração de documento de saída por CNPJ. | .F. | média |
| `MV_FATGFE` | Interromper emissão da NF quando ocorret erro na integração com GFE (1-Sim, 2-Não). | (vazio) | baixa |
| `MV_FATMNTP` | Controla a exibição de produtos na oportunidade. | N | baixa |
| `MV_FATOINF` | Indica o número de caracteres que podem ser informados no campo Outras Informações do pedido. | N | baixa |
| `MV_FATPROP` | Define se cria Orçamento ou Proposta Comercial ao clicar em Proposta na tela de Oportunidade. | C | baixa |
| `MV_FATROD` | Se estiver como verdadeiro, uma janela solicitará a seleção manual do vendedor. | .T. | baixa |
| `MV_FATSLG` | Utiliza o cadastro de estação na impressão de cupom fiscal pelo faturamento, sendo: .T. | .T. | baixa |
| `MV_FATSOPD` | Entidade geradora da dimensão de demanda 1 para o S&OP Neogrid. | 1 | baixa |
| `MV_FATSOPP` | Path em que serão gerados os arquivos de exportação para o S&OP Neogrid. | (vazio) | baixa |
| `MV_FATTEPC` | Define se a tela do Pedido de Venda será exibida, quando for gerado pela efetivação do orçamento. | T | baixa |
| `MV_FATTOT` | Indica se deve ou não ser avaliado o faturamento total dos pedidos de venda na geração da nota fiscal. | N | baixa |
| `MV_FATTRAS` | Valor padrão de traslado até o prospect/cliente (padrão 1h). | N | baixa |
| `MV_FATTRAV` | Trava de registros na gravação de pedido e nota (1=SA1, 2=SA2, 3=SB2, 4=todos). | (vazio) | média |
| `MV_FATTSPD` | Define uma TES de saída padrão para a importação de Programação de Entrega via TOTVS Colaboração. | (vazio) | baixa |
| `MV_FCIMOD` | Indica quais espécies de documento serão considerados para utilização do código da FCI no faturamento de... | (vazio) | baixa |
| `MV_FISAUCF` | Habilita a classificação automática da origem para os produtos vendidos. | .F. | baixa |
| `MV_FISFRAS` | Indica se utilizará a rastreabilidade no Faturamento para preenchimento dos campos que necessitam desta... | .T. | baixa |
| `MV_FOLGAPV` | Tolerância em dias da liberação automática em relação à data de entrega do item. | 9999 | média |
| `MV_FORMGAR` | Fórmula utilizada para o cálculo da data de garantia do produto/equipamento. | dDataBase+90 | baixa |
| `MV_FORMLOT` | Código da fórmula default utilizada para preenchimento dos lotes. | (vazio) | baixa |
| `MV_FORNCOM` | Indica qual o código padrão para o vendedor no cadastro de Fornecedores quando da implantação de um título a... | VENDER | baixa |
| `MV_FRETEST` | Define alíquotas internas de ICMS de cada estado a serem utilizadas nas notas de conhecimento de frete. | (vazio) | baixa |
| `MV_FRETMOE` | Respeita a moeda do pedido de venda para frete/seguro. | N | baixa |
| `MV_FRTBASE` | ⚠️ pré-2027: Soma o frete na base de cálculo de PIS e COFINS (T) ou não (F). | F | média |
| `MV_FTP3CL1` | Indica o código do cliente utilizado no retorno de poder de terceiros. | (vazio) | baixa |
| `MV_FTP3CL2` | Indica a loja do cliente utilizado no retorno de poder de terceiros. | (vazio) | baixa |
| `MV_FTP3FO1` | Indica o código do fornecedor utilizado no retorno de poder de terceiros. | (vazio) | baixa |
| `MV_FTP3FO2` | Indica a loja do fornecedor utilizado no retorno de poder de terceiros. | (vazio) | baixa |
| `MV_FTREVIS` | Indica o tratamento quanto à criação de revisões na alteração da oportunidade de venda. | 2 | baixa |
| `MV_FTRSOMA` | Indica o percentual para adicionar ao saldo da verba de venda, quando o preço de venda for maior que o preço... | 100 | baixa |
| `MV_GERABLQ` | Indica se deve gerar bloqueio de estoque para produtos que controlam rastro ou localização. | N | baixa |
| `MV_GERAOPI` | Gera OP do produto intermediário, a partir de OP do produto principal, podendo ser configurado com: T - Gera... | F | baixa |
| `MV_GERASC` | Gera Solicitação de Compras, a partir da inclusão da Ordem de Produção, podendo ser configurado com: T - Gera... | F | baixa |
| `MV_GERIMPV` | Determina se a empresa vai utilizar roteiro para cálculo de impostos variáveis (internacionalização). | N | baixa |
| `MV_GFEI11` | Integração de Nota Fiscal de Saída. | 1 | baixa |
| `MV_GRADE` | Habilita a utilização do recurso grade de produto: T - Ativa o uso da grade de produto. | T | baixa |
| `MV_GRDMULT` | Indica os programas, separados por vírgula que utilizarão a grade multicampo. | (vazio) | baixa |
| `MV_GREGNEG` | Indica se no PV deve ser sugerido Tabela de Preço e Condição de Pagto a partir da Regra de Negócio. | .F. | baixa |
| `MV_GRUPFAT` | Define a origem da chave de agrupamento dos produtos na preparação da Nota Fiscal de Saída. | SB1->B1_GRUPO | baixa |
| `MV_GRUPO` | Determina quantas posições do código do produto são usadas para identificar a quebra por grupo em alguns... | 5 | baixa |
| `MV_GRVBLQ2` | Indica se quando a liberação for parcial deve-se gerar uma nova liberação bloqueada. | F | baixa |
| `MV_HBLCONT` | Indica se o bloqueio de campos será realizado na geração do pedido de venda do contrato de parceria. | N | baixa |
| `MV_HORARMT` | Horário gravado nos campos F1_HORA / F2_HORA. | 2 | baixa |
| `MV_HCATSUP` | Indica no processo de Precificação, que será herdado produtos e Itens de precificação de Categorias... | .T. | baixa |
| `MV_HVERAO` | Define se o local físico do servidor está em Horário de Verão. | (vazio) | baixa |
| `MV_ICMPAD` | Define a alíquota de ICMS aplicada em operações dentro do estado onde a empresa está localizada (17 ou 18%). | 18 | baixa |
| `MV_ICMPAUT` | ⚠️ pré-2027: Informar se o ICMS de Pauta (Solidário) deverá ser calculado com base no valor de pauta, mesmo que o preço de... | T | baixa |
| `MV_ICMS` | Define a natureza a ser utilizada na geração automática do título com o valor do ICMS apurado no período pela... | ICMS | baixa |
| `MV_ICPAUTA` | ⚠️ pré-2027: Indica se o frete, seguro e despesa são incorporados à base do ICMS, podendo ser configurado com: 1 - Não... | (vazio) | baixa |
| `MV_IDMEMO` | Número de sequência dos campos tipo MEMO no SYP. | 000001 | baixa |
| `MV_IFATDPR` | Informa se a integração entre os módulos SIGAFAT e SIGADPR está ativada ou não. | .T. | baixa |
| `MV_IMPADIC` | Define se devem ser impressas a informações adicionais do produto no DANFE. | .T. | baixa |
| `MV_IMPFIS` | Impressora utilizada para impressão de Cupom Fiscal. | Bematech Fiscal | baixa |
| `MV_IMPINCE` | Impostos que incidem na NF de entrada. | (vazio) | baixa |
| `MV_IMPINCS` | Impostos que incidem na NF de saída. | (vazio) | baixa |
| `MV_IMPSX1` | Imprime perguntas no cabeçalho do relatório. | S | baixa |
| `MV_INDUPF` | Informe o campo para utilizar na tabela SM2 para informar o indexador UPF/MT. | (vazio) | baixa |
| `MV_INSS` | Natureza do título de INSS retido. | INSS | alta |
| `MV_INTACD` | Integra ACD. | 0 | baixa |
| `MV_INTGFE` | Ativa integração com o TOTVS GFE. | .F. | baixa |
| `MV_INTGFE2` | Modo de integração entre Protheus e GFE (1-Direto 2-XML). | (vazio) | baixa |
| `MV_INTPMS` | Identifica se o módulo Controle de Projetos está integrado aos outros módulos. | S | baixa |
| `MV_INTTMS` | Identifica se o módulo TMS está integrado aos outros módulos. | T | baixa |
| `MV_IPIBRUT` | Informe o tipo de cálculo para o valor de IPI pelo valor bruto. | S | baixa |
| `MV_IPITP9` | Define se o IPI está incluso no valor das parcelas quando utilizando condição de pagamento tipo 9 por valor. | N | baixa |
| `MV_IPIZFM` | ⚠️ pré-2027: Indica se o desconto referente a PIS e COFINS Zona Franca de Manaus deverá ser aplicado na base do IPI. | T | baixa |
| `MV_IRF` | Natureza do título de IRRF retido. | IRF | alta |
| `MV_ISS` | Natureza do título de ISS gerado pela apuração ou retenção. | ISS | alta |
| `MV_ISSPRG` | Indica se usa cálculo de ISS progressivo. | N | baixa |
| `MV_ISSXMUN` | Tratamento de ISS por Município: .T.-Habilitado e .F.-Desabilitado. | .F. | baixa |
| `MV_JUROS` | Taxa informada para calcular o valor presente das cotações de compra. | 5.0000 | baixa |
| `MV_LIBACIM` | Bloqueia liberação de pedido com quantidade liberada maior que a do pedido. | T | alta |
| `MV_LIBGRUP` | Quando informado N, a preparação das Notas Fiscais utilizará o parâmetro MV_NUMITEM para quantidade máxima de... | N | baixa |
| `MV_LIBNODP` | Avalia crédito de pedidos que não geram duplicatas. | N | média |
| `MV_LIBVINC` | Indica se deve ou não liberar a edição dos itens do pedido de venda vinculados a uma O.S. | .T. | baixa |
| `MV_LIMAJU` | Define limite para ajustes na digitação dos itens do rodapé das notas fiscais de entrada. | 10 | baixa |
| `MV_LIMFTAL` | Valor-limite de faturamento para clientes não-contribuintes de ICMS para o Estado de Alagoas. | 0 | baixa |
| `MV_LIMINCR` | Valor mínimo para avaliar limite de crédito, em moeda corrente. | 0.00 | média |
| `MV_LIMINSS` | Valor-limite de retenção de INSS para pessoa física. | 0 | alta |
| `MV_LIQAUTO` | Parâmetro utilizado para localizações. | (vazio) | baixa |
| `MV_LJ10925` | ⚠️ pré-2027: Considera a retenção de todas as lojas do cliente ou só da loja atual. | 1 | alta |
| `MV_LJCATGP` | Ativa um Grupo de Produtos a mais de uma Categoria na estrutura. | .T. | baixa |
| `MV_LJCATRG` | Ativar uma Ref. | .T. | baixa |
| `MV_LJCNVDA` | Habilita a integração entre os módulos SIGALOJA e Front Loja, com o cenário de vendas, utilizando as regras... | .T. | baixa |
| `MV_LJECOMO` | E-Commerce Cia Shop .T. | (vazio) | baixa |
| `MV_LJGEPRE` | Habilita a atualização do Painel de Gestão. | .F. | baixa |
| `MV_LJGRMR` | Define se na operação da Redução Z, grava o Mapa Resumo (SFI) | S | baixa |
| `MV_LJLPTIR` | Código TES inteligente a ser utilizado para operação de remessa na lista de presentes. | (vazio) | baixa |
| `MV_LJLPTSR` | Código do TES a ser utilizado para operações de remessa na lista de presentes. | (vazio) | baixa |
| `MV_LJLSPRE` | Ativa o processo de Lista de Presente. | .F. | baixa |
| `MV_LJNFSXE` | Define se ativa a codificação do número da nota pelo SX5 (padrão), ou pelo SXE/SXF. | (vazio) | baixa |
| `MV_LJPAFEC` | Habilita PAF-ECF. | .F. | baixa |
| `MV_LJPRDSV` | Habilita a geração de nota fiscal separadamente para venda com itens de produto e itens de serviço. | .T. | baixa |
| `MV_LJRETVL` | Valor da tabela de Preço. | 3 | baixa |
| `MV_LOCALIZ` | Indica se produtos podem usar controle de localização física ou não. | S | baixa |
| `MV_LOGERRO` | Indica quantos logs de erro deverão ser armazenados em error.log. | 1 | baixa |
| `MV_LOGEXNF` | Ativa a gravação de LOGs na tabela CV8. | .F. | baixa |
| `MV_LOGFAT` | Liga o log do módulo Faturamento (1 = habilita). | 1 | média |
| `MV_LOGPMS` | Habilita o log para o módulo de Gestão de Projetos. | 1 | baixa |
| `MV_LOGSERV` | Liga o log independente de módulo (FAT, TEC, TMK, PMS). | 1 | média |
| `MV_LOGSIGA` | Identificador para controle de operações, geração de log com base nas operações realizadas. | NNNNN | baixa |
| `MV_LOGTEC` | Habilita o log para o módulo de Gestão de Serviços. | 1 | baixa |
| `MV_LOGTMK` | Habilita o log para o módulo de Callcenter. | 1 | baixa |
| `MV_LOJARPS` | Série da nota fiscal de serviço (RPS). | RPS | alta |
| `MV_LOTVENC` | Indica se utiliza lotes/sub-lotes com a data de validade vencida. | S | baixa |
| `MV_LPADICM` | Lançamentos padrões para Apuração de ICMS pelo módulo SIGAFIS (Título, Estorno) | 710,711 | baixa |
| `MV_LSERIE2` | Determina a utilização da Série com 4 dígitos. | F | baixa |
| `MV_MARK` | Flag de marcação dos registros para MarkBrowse. | 0696 | baixa |
| `MV_MASCGRD` | Indica a máscara da grade 1º Parâmetro - Tamanho do Código Fixo, 2º e 3º Parâmetro - Tamanho dos Códigos... | 11,02,02 | baixa |
| `MV_MAXD` | Máximo de duplicatas geradas no desdobramento automático (até 27). | 27 | média |
| `MV_MCUSTO` | Moeda usada na verificação do limite de crédito do cliente. | 2 | média |
| `MV_MILHAR` | Usada na função que edita a máscara de impressão para os relatórios. | T | baixa |
| `MV_MKPICPT` | Indica se o cálculo do ICMS de pauta considera ou não a margem de lucro conforme a configuração do campo Marg. | 1 | baixa |
| `MV_MOEDA1` | Título da moeda 1. | REAIS | baixa |
| `MV_MOEDA2` | Título da moeda 2. | DÓLAR | baixa |
| `MV_MOEDA3` | Título da moeda 3. | UFIR | baixa |
| `MV_MOEDA4` | Título da moeda 4. | MARCO ALEMÃO | baixa |
| `MV_MOEDA5` | Título da moeda 5. | IENE | baixa |
| `MV_MOEDTIT` | Determina a moeda do título gerado pelo faturamento. | N | baixa |
| `MV_MPRCBAS` | Se igual a 1 converte o preço da tabela de preço pela moeda, se 2 considera o preço da tabela de preço. | (vazio) | baixa |
| `MV_MPROSPT` | Moeda utilizada para verificação do limite de crédito informado no cadastro prospect. | 1 | baixa |
| `MV_MSIDENT` | Identificador de registros. | 0 | baixa |
| `MV_MT10925` | ⚠️ pré-2027: Base de retenção PCC: todos os títulos ou só os que tiveram imposto retido. | 1 | alta |
| `MV_MUDANUM` | Permite alterar o número da nota (uso restrito a SC com MV_TPNRNFS=3). | .T. | média |
| `MV_NATCOM` | Natureza que identifica as comissões de vendas no fluxo de caixa. | "COMISSOES" | média |
| `MV_NATDPBC` | Natureza de despesas bancárias. | DESP BANC | baixa |
| `MV_NCCRESI` | Gera NCC no financeiro ao eliminar resíduo de pedido originado no SIGALOJA. | .T. | média |
| `MV_NFCHGDT` | Define se será automática a alteração da data do Sistema operacional, na troca de data-base. | T | baixa |
| `MV_NFDURL` | Endereço do web service da NFD, se usada. | (vazio) | média |
| `MV_NFEARG1` | Indica as espécies de notas fiscais válidas para geração da Nota Fiscal Eletrônica. | (vazio) | baixa |
| `MV_NFEARG2` | Indica as séries de notas fiscais válidas para geração da Nota Fiscal Eletrônica | (vazio) | baixa |
| `MV_NFEARG3` | Valor limite de geração por lote das notas fiscais série B, para geração da Nota Fiscal Eletrônica. | (vazio) | baixa |
| `MV_NFEQUEB` | Gera uma nota por código de serviço quando o pedido tem códigos diferentes. | F | alta |
| `MV_NFNAMAR` | Tipos de notas fiscais que não deverão atualizar amarração PRODUTO X CLIENTE (SA7). | (vazio) | baixa |
| `MV_NFS_JOB` | Atualização de estoque por job após a nota (exige job FAXJOB configurado). | .F. | média |
| `MV_NGINN` | Indicar o caminho do diretório dentro do ROOTPATH do Protheus onde será lido os arquivos de retorno recebidos... | (vazio) | baixa |
| `MV_NGLIDOS` | Indicar o caminho do diretório dentro do ROOTPATH do Protheus onde será armazenado os arquivos após lidos e... | (vazio) | baixa |
| `MV_NGOUT` | Indicar o caminho do diretório dentro do ROOTPATH do Protheus onde será gravado os arquivos a serem enviados... | (vazio) | baixa |
| `MV_NGSGAFA` | Integração Gestão Ambiental (SGA) e Faturamento. | "2" | baixa |
| `MV_NOMEDOT` | Nome do arquivo que contém todas as macros usadas na impressão (exemplo) | MacroPadrao.DOT | baixa |
| `MV_NORM` | Caracter ASCII utilizado para descompactar a impressora. | 18 | baixa |
| `MV_NORTE` | Tabelas de estados pertencentes ao norte/nordeste que trabalham com operações interestaduais aplicando... | AC/AL/AM/AP/BA/CE/DF/ES/GO/MA/MS/ | baixa |
| `MV_NOTAPAD` | Layout padrão de impressão da nota fiscal. | NFISCAL.NF2 | média |
| `MV_NPERM` | Define a quantidade de estações na rede que utilizam o Sistema. | 2 | baixa |
| `MV_NRETCOL` | Informar a quantidade de registros que deseja retornar a cada solicitação do TSS com a NeoGrid. | 10 | baixa |
| `MV_NUMITEN` | Máximo de itens por nota; quebra a nota automaticamente. | 99 | média |
| `MV_NUMLIN` | Limita a quantidade de linhas do documento no lançamento contábil. | 99 | baixa |
| `MV_NUMPARC` | Máximo de parcelas na condição de pagamento tipo 9 (até 26). | 4 | média |
| `MV_OPLBEST` | Utilizado na liberação manual de estoques para permitir a definição da opção padrão de liberação, onde: 0 -... | (vazio) | baixa |
| `MV_OPTNFS` | Modo da contabilização off-line do documento de saída (alias CTBANFS ou não). | (vazio) | média |
| `MV_ORCCOT` | Indica se somente uma cotação do cliente será aprovada. | F | baixa |
| `MV_ORCIMPR` | Nome da UserFunction para impressão dos orçamentos. | ORCFAT | baixa |
| `MV_ORCLIPD` | Código do cliente + loja padrão para orçamentos. | 00000101 | baixa |
| `MV_ORCPGPD` | Código da condição de pagamento padrão para orçamentos. | 001 | baixa |
| `MV_ORCSLIB` | Define se, na efetivação manual do orçamento de venda, considera a pergunta Sugere Quant. | (vazio) | baixa |
| `MV_ORDGRDP` | Indica se os códigos das tabelas de linha e coluna que compõem a grade de produtos são ordenados... | T | baixa |
| `MV_ORRECAL` | Informa ao Sistema se está habilitado o recálculo da tabela de preço na troca da tabela de preço, para o... | F | baixa |
| `MV_PAISLOC` | Sigla do país de uso do sistema (BRA). | BRA | média |
| `MV_PAPEL` | Cod.cargos utilizados como PAPEL no time de vendas. | (vazio) | baixa |
| `MV_PATTERM` | Caminho para gravação do documento final impresso (arquivo do Word) | c:\wordtmp\ | baixa |
| `MV_PATWORD` | Caminho para armazenamento dos DOTS na máquina do usuário CLIENT | c:\wordstd\ (Exemplo) | baixa |
| `MV_PDEVLOC` | Define se quando ocorrer um estorno de movimento com controle de localização deve-se: 0-Redistribuir; | 2 | baixa |
| `MV_PEDFREZ` | Indica se a primeira coluna será congelada no freeze do browse de itens no pedido de venda. | 0 | baixa |
| `MV_PEDIDOA` | Limite de crédito por pedido para clientes da classe A. | 0.00 | média |
| `MV_PEDIDOB` | Limite de crédito por pedido para clientes da classe B. | 0.00 | média |
| `MV_PEDIDOC` | Limite de crédito por pedido para clientes da classe C. | 0.00 | média |
| `MV_PERCATM` | Percentual da carga tributária do destinatário MT. | (vazio) | baixa |
| `MV_PERCIB` | Indica o percentual de retenção do imposto de ingressos brutos para os estados Argentinos. | 0.75 | baixa |
| `MV_PERCIVA` | Indica o percentual de retenção do Imposto sobre Valores Agregados - IVA para os Estados Argentinos. | 10.5 | baixa |
| `MV_PERMAX` | Percentual máximo do limite de crédito que um pedido pode comprometer. | 100 | média |
| `MV_PICTTEL` | 1 = Não utiliza edição no campo de telefone, formato padrão 9999999. | 1 | baixa |
| `MV_PISCOFP` | ⚠️ pré-2027: Usa a segunda unidade de medida no cálculo de PIS/COFINS por pauta. | (vazio) | média |
| `MV_PISPAUT` | ⚠️ pré-2027: Indica se o valor de pauta do PIS é o imposto (T) ou a base (F). | T | média |
| `MV_PORT` | Indica o número da porta de saída para impressora. | 1 | baixa |
| `MV_PORTFIS` | Porta em que a Impressora Fiscal está conectada | COM1 | baixa |
| `MV_POSCLFT` | Permite definir, em Consulta Posição de Clientes, a exibição dos pedidos que não geram duplicadas no... | (vazio) | baixa |
| `MV_PRCAMAR` | Indica com qual preço a amarração Cliente x Produto será atualizada. | (vazio) | baixa |
| `MV_PRCCTR` | Indica ao Sistema se, na captação do pedido ou orçamento de venda, o Sistema respeitará o preço negociado no... | T | baixa |
| `MV_PRCDEC` | Arredondamento em zero decimais em itens com desconto (respeita MV_CENT). | T | média |
| `MV_PRCORC` | Indica se no orçamento de venda considera o preço dos componentes ou do produto pai, sendo: .T. | T | baixa |
| `MV_PRELAN` | Lançamento contábil automático ou com pré-lançamento (S, N ou D). | N | média |
| `MV_PRINT` | Direciona a saída de relatórios: Impressora; | 36 | baixa |
| `MV_PRODHOR` | Código do produto hora para geração do pedido de venda. | HORAS | baixa |
| `MV_PRXLOTE` | Próximo número de lote disponível. | 000006 | baixa |
| `MV_PSWNFD` | Senha de acesso à NFD (não registrar valores em documentos). | (vazio) | média |
| `MV_PVRECAL` | Este parâmetro informa ao Sistema se o recálculo da Tabela de Preço está habilitado quando da troca da tabela... | F | baixa |
| `MV_PZRESER` | Prazo padrão de validade das reservas (em dias). | 10 | baixa |
| `MV_QART65` | Quantidade máxima para dispensa dos produtos destacados no artigo 65 do TICMS PR. | 600 | baixa |
| `MV_QEMPV` | Indica se é subtraída a quantidade empenhada na avaliação do saldo do pedido de venda. | F | baixa |
| `MV_QLIBDEV` | Libera a devolução parcial de entradas que mesmo tendo parte de seu saldo liberado, ainda possui saldo no CQ... | F | baixa |
| `MV_RCSTIPI` | CST utilizada quando for zerada automaticamente a Base do IPI, por Rastro do ATIVO. | (vazio) | baixa |
| `MV_RF10925` | ⚠️ pré-2027: Data de referência inicial dos procedimentos de retenção PCC. | 26/07/04 | alta |
| `MV_RSATIVO` | Habilita o Rastro do Ativo para o cálculo do IPI, na primeira saída. | .F. | baixa |
| `MV_RASTRO` | Determina a utilização ou não da rastreabilidade dos lotes de produção. | S | baixa |
| `MV_RATCOF` | ⚠️ pré-2027: Rateia a retenção de COFINS pelas parcelas do título ou lança tudo na primeira. | .T. | alta |
| `MV_RATCSLL` | Rateia a retenção de CSLL pelas parcelas do título ou lança tudo na primeira. | .T. | alta |
| `MV_RATDESP` | Indica se nas NFs de Entrada e Saída o rateio do frete/despesas/seguro será efetuado por: 1 - Valor; | FR=1;SEG=1;DESP=1 | baixa |
| `MV_RATPIS` | ⚠️ pré-2027: Rateia a retenção de PIS pelas parcelas do título ou lança tudo na primeira. | .T. | alta |
| `MV_RE` | Informe o campo do arquivo SD2 que irá receber o número do Registro de Exportação. | (vazio) | baixa |
| `MV_RECEST` | Utilizado para identificar o código dado à Secretaria do Estado para pagamento do ICMS. | ESTADO | baixa |
| `MV_REDUZID` | Indica se a digitação das contas contábeis será por: S - Conta reduzida; | N | baixa |
| `MV_REGDPRI` | Indica a ordem de busca a ser considerada para avaliação da regra de desconto. | 2 | baixa |
| `MV_REGESIM` | Habilita o Registro Simplificado MT. | .F. | baixa |
| `MV_RELT` | Diretório para gravação dos relatórios, quando impressão em disco. | \RELATO\ | baixa |
| `MV_REMSAI` | A numeração do remito é sequencial, segundo o conteúdo do parâmetro | (vazio) | baixa |
| `MV_REPGOPC` | Indica se permite repetir o mesmo grupo de opcionais em vários níveis ou não. | N | baixa |
| `MV_REPROD` | Código do Produto - Disponibilizado em tabela pelo Governo da Província de Buenos Aires. | (vazio) | baixa |
| `MV_RESAUT` | Indica se após a inclusão de um item de pedido de venda com lote (rastreabilidade) deve-se efetuar... | F | baixa |
| `MV_RESC6` | Informe o campo do arquivo SC6, que irá receber o número do Registro de Exportação. | (vazio) | baixa |
| `MV_RESERVA` | Depura reserva automaticamente na entrada do módulo que utilizar o arquivo. | T | baixa |
| `MV_RESEST` | Indica se o estoque deve ser reservado para clientes que possuem bloqueio de crédito. | F | baixa |
| `MV_RESPFIS` | Responsável pelo Fiscal, para efeito de contato. | FISCAL | baixa |
| `MV_REUN` | Unidade de Medida - Disponibilizada em tabela pelo Governo da Província de Buenos Aires. | (vazio) | baixa |
| `MV_REVPLAN` | Define se utiliza controle de revisão para Planilhas de Formação de Preço: (T) utiliza ou (F) não utiliza. | .T. | baixa |
| `MV_RISCOB` | Dias de atraso tolerados para cliente de risco B na liberação de crédito. | 30 | alta |
| `MV_RISCOC` | Dias de atraso tolerados para cliente de risco C na liberação de crédito. | 20 | alta |
| `MV_RISCOD` | Dias de atraso tolerados para cliente de risco D na liberação de crédito. | 10 | alta |
| `MV_RNDCF2` | ⚠️ pré-2027: Arredondamento da COFINS na apuração (T arredonda; F trunca). | T | média |
| `MV_RNDCF3` | ⚠️ pré-2027: Indica o padrão de arredondamento no cálculo da Cofins de Substituição Tributária, podendo ser configurado... | T | baixa |
| `MV_RNDCOF` | ⚠️ pré-2027: Arredondamento da COFINS na retenção (T arredonda; F trunca). | T | média |
| `MV_RNDCSL` | Arredondamento da CSLL na retenção (T arredonda; F trunca). | T | média |
| `MV_RNDFUN` | Arredondamento do FUNRURAL (T arredonda; F trunca). | T | média |
| `MV_RNDICM` | Arredondamento do ICMS (T arredonda; F trunca). | T | média |
| `MV_RNDINS` | Arredondamento do INSS (T arredonda; F trunca). | (vazio) | alta |
| `MV_RNDIPI` | Indica o padrão de arredondamento no cálculo do IPI. | T | baixa |
| `MV_RNDIRF` | Arredondamento do IRRF (T arredonda; F trunca). | T | alta |
| `MV_RNDISS` | Arredondamento do ISS sobre o total da nota (exigido pela DES de São Paulo). | T | alta |
| `MV_RNDPIS` | ⚠️ pré-2027: Arredondamento do PIS na retenção (T arredonda; F trunca). | T | média |
| `MV_RNDPREC` | Precisão do arredondamento dos cálculos fiscais (3 ou mais = nova precisão). | (vazio) | média |
| `MV_RNDPS2` | ⚠️ pré-2027: Arredondamento do PIS na apuração (T arredonda; F trunca). | T | média |
| `MV_RNDPS3` | ⚠️ pré-2027: Indica o padrão de arredondamento no cálculo do PIS de Substituição Tributária, podendo ser configurado com:... | (vazio) | baixa |
| `MV_RNDSOBR` | Mantém (T) ou descarta (F) a sobra da 3ª casa no truncamento de impostos. | .T. | média |
| `MV_RODAPE` | Título utilizado no rodapé dos relatórios. | (vazio) | baixa |
| `MV_RPSREL` | Permite a mudança na estrutura do relatório de pré-documento de saída. | MATR800A | baixa |
| `MV_RSDOFAT` | Permite aproveitar itens de pedidos eliminados por resíduo. | S | média |
| `MV_RTIPESP` | Define o tratamento de impostos financeiros na gravação do documento de saída. | (vazio) | baixa |
| `MV_RTIPFIN` | Indica se, no documento de saída, os impostos financeiros são atribuídos à primeira parcela ou rateado entre... | (vazio) | baixa |
| `MV_SABFERI` | Indica se considera sábados como feriado quando da utilização da DataValida(). | S | baixa |
| `MV_SALTPAG` | Indica se o salto de página deve acontecer antes ou depois da impressão do relatório. | S | baixa |
| `MV_SELLOTE` | Utilizado na liberação manual de estoques para permitir a seleção de lotes por meio de da opção, onde: 1 –... | 2 | baixa |
| `MV_SELPLOT` | Permite configurar se o usuário quer trocar somente os endereços do lote escolhido no pedido de venda ou... | 2 | baixa |
| `MV_SELTNEW` | Utiliza seleção de diferentes lotes na liberação manual de estoque do pedido de vendas? .T. | .T. | baixa |
| `MV_SERASA` | Habilita a integração com o produto String de dados - IP23. | (vazio) | baixa |
| `MV_SERASA1` | Informa o valor máximo de RISKSCORING para liberação automática do crédito. | (vazio) | baixa |
| `MV_SERASA2` | Informe o valor máximo de PRINAD para liberação automática do crédito. | (vazio) | baixa |
| `MV_SERASA3` | Informa o valor mínimo de RISKSCORING para bloqueio automático do crédito. | (vazio) | baixa |
| `MV_SERASA4` | Informa o valor mínimo de PRINAD para bloqueio automático do crédito. | (vazio) | baixa |
| `MV_SERASA5` | Informa a periodicidade de atualização das mensagens de referência do Produto String de dados – IP23. | (vazio) | baixa |
| `MV_SERCUP` | Séries de notas fiscais utilizadas como cupom fiscal. | CP | baixa |
| `MV_SFABSA1` | Campos (separados por ;) desabilitados para edição no momento da alteração do cadastro de clientes. | (vazio) | baixa |
| `MV_SIGNADM` | E-mail do administrador do sistema Signature. | (vazio) | baixa |
| `MV_SIGNAWS` | URL do WebService de Signature para a transmissão de documentos eletrônicos. | (vazio) | baixa |
| `MV_SIGNPAS` | Password do administrador do sistema Signature para a transmissão de documentos eletrônicos. | (vazio) | baixa |
| `MV_SIGNTCO` | Número de identificação do Contribuinte quando for Contribuinte especial para utilizar na transmissão de... | (vazio) | baixa |
| `MV_SIGNUSR` | Nome de usuário para assinatura no serviço Signature, para a transmissão de documentos eletrônicos. | (vazio) | baixa |
| `MV_SIMB1` | Símbolo utilizado pela moeda 1 do Sistema. | R$ | baixa |
| `MV_SIMB2` | Símbolo utilizado pela moeda 2 do Sistema. | US$ | baixa |
| `MV_SIMB3` | Símbolo utilizado pela moeda 3 do Sistema. | UFIR | baixa |
| `MV_SIMB4` | Símbolo utilizado pela moeda 4 do Sistema. | MARCO | baixa |
| `MV_SIMB5` | Símbolo utilizado pela moeda 5 do Sistema. | IENE | baixa |
| `MV_SOLBRUT` | ICMS solidário pelo bruto. | F | baixa |
| `MV_SOMAICM` | Calcula a base de imposto IPI com o valor do imposto do ICMS próprio. | .F. | baixa |
| `MV_SPEDCOL` | Indica se usa TOTVS Colaboração (S/N). | N | média |
| `MV_SPEDEXP` | Define a quantidade de dias que o Sistema espera para excluir a NFe da base de dados. | (vazio) | baixa |
| `MV_SPEDURL` | Informe o endereço do servidor. | (vazio) | baixa |
| `MV_SRVPOR` | Alíquotas de retenção de ISS por tipo de isenção (total, parcial, nenhuma). | T0P5N7 | alta |
| `MV_STPTPER` | Estado (CC) e Percentual (CCCC) para o cálculo automático da utilização da Base de Cálculo (Pauta X Valor)... | (vazio) | baixa |
| `MV_SUBTRIB` | Número da Inscrição Estadual do Contribuinte em outro Estado, quando houver Substituição Tributária. | (vazio) | baixa |
| `MV_TABCENT` | Indica se a tabela de preços irá respeitar o cliente e a loja de entrega, "1" ou não "2" (não respeita) | 2 | baixa |
| `MV_TABECON` | Alias das tabelas que poderão ser atualizadas pelos Indicadores Econômicos automaticamente perante a captura... | NW6;CN7 | baixa |
| `MV_TABPAD` | Tabela de preço padrão para digitação de vendas. | 1 | alta |
| `MV_TABPR01` | Título da tabela de preço 001. | PRECO 001 | baixa |
| `MV_TABPR02` | Título da tabela de preço 002. | PRECO 002 | baixa |
| `MV_TABPR03` | Título da tabela de preço 003. | PRECO 003 | baixa |
| `MV_TABPR04` | Título da tabela de preço 004. | PRECO 004 | baixa |
| `MV_TABPR05` | Título da tabela de preço 005. | PRECO 005 | baixa |
| `MV_TABPR06` | Título da tabela de preço 006. | PRECO 006 | baixa |
| `MV_TABPR07` | Título da tabela de preço 007. | PRECO 007 | baixa |
| `MV_TABPR08` | Título da tabela de preço 008. | PRECO 008 | baixa |
| `MV_TABPR09` | Título da tabela de preço 009. | PRECO 009 | baixa |
| `MV_TABVIST` | Identifica qual tabela contém o preço à vista. | (vazio) | baixa |
| `MV_TCNEW` | Documentos que usam o novo modelo TOTVS Colaboração (3 = NFS-e). | 0 | média |
| `MV_TD10925` | ⚠️ pré-2027: Data para cálculo do valor de títulos que tiveram retenção PCC. | 1 | alta |
| `MV_TELAPVX` | Desabilita o X no canto superior direito da tela do pedido de vendas no momento da sua inclusão, exclusão ou... | .T. | baixa |
| `MV_TEMPWRD` | Cria um modelo de integração Word para o Template de proposta comercial. | .T. | baixa |
| `MV_TESVEND` | Informe o TES utilizado para o processamento das Notas Fiscais de Venda a Ordem. | (vazio) | baixa |
| `MV_TIPACRD` | Tipo Análise de Crédito. | 1 | baixa |
| `MV_TIPCPDT` | Preenchimento da data de entrega na cópia do pedido de venda. | 1 | média |
| `MV_TIPO9SP` | Permite gravar pedido com condição tipo 9 sem informar as parcelas. | .T. | média |
| `MV_TIPOPRZ` | Tipo de prazo para excluir NFS-e: até certo dia do mês seguinte ou X dias após a emissão. | 1 | alta |
| `MV_TIPRES` | Indica se: .T. | .T. | baixa |
| `MV_TMSMFAT` | Modo de Faturamento do TMS. | (vazio) | baixa |
| `MV_TMSUFPG` | Indica o Estado que será utilizado na escrituração dos documentos de transporte, sendo que T- Pagador do... | T | baixa |
| `MV_TOLLAYO` | Layout Política. | (vazio) | baixa |
| `MV_TOLPOCL` | Política de Cliente. | (vazio) | baixa |
| `MV_TOLPOVE` | Política de Venda. | (vazio) | baixa |
| `MV_TOLSENH` | Senha Intellector. | (vazio) | baixa |
| `MV_TOLTICL` | Tipo de Política de Cliente.Integração Microsiga Protheus® e Intellector | (vazio) | baixa |
| `MV_TOLTIVE` | Tipo de Política de Venda. | (vazio) | baixa |
| `MV_TOLURL` | WSDL Intellector. | (vazio) | baixa |
| `MV_TOLUSUA` | Usuário Intellector. | (vazio) | baixa |
| `MV_TPABISS` | Como abater o ISS quando o cliente recolhe: desconto na principal ou título de abatimento. | (vazio) | alta |
| `MV_TPALCOF` | ⚠️ pré-2027: Origem da alíquota de COFINS na retenção (natureza, produto ou MV_TXCOFIN). | 2 | alta |
| `MV_TPALCSL` | Origem da alíquota de CSLL na retenção (natureza, produto ou MV_TXCSLL). | 2 | alta |
| `MV_TPALPIS` | ⚠️ pré-2027: Origem da alíquota de PIS na retenção (natureza, produto ou MV_TXPIS). | 2 | alta |
| `MV_TPBONUS` | Parâmetro utilizado nas regras de bonificação. | .F. | baixa |
| `MV_TPCOMIS` | Cálculo da comissão: O = on-line; B = batch. | O | média |
| `MV_TPCOMLJ` | Tem a mesma finalidade/características do MV_TPCOMIS, entretanto somente é utilizado no SIGALOJA | B | baixa |
| `MV_TPDPIND` | Este parâmetro permite o tratamento, no pedido de venda, do tipo de rateio do desconto de indenização por... | (vazio) | baixa |
| `MV_TPEFETP` | Define o tipo de efetivação da publicação: "1" – Incremental. | “1” | baixa |
| `MV_TPNFISS` | Tipos de documento (E entrada, S saída) que calculam ISS só pela natureza. | E | alta |
| `MV_TPNRNFS` | Forma de controle da numeração de documentos de saída: SX5, SXE/SXF ou SD9. | (vazio) | alta |
| `MV_TPRTDSP` | Frete, seguro e despesa do pedido por liberação ou pelo total do pedido. | 1 | média |
| `MV_TPSALDO` | Tipo de saldo a considerar nos movimentos internos. | Q | baixa |
| `MV_TPSOLCF` | Informe os tipos de cliente/fornecedores que possuem cálculo de ICMS solidário. | "s,f" | baixa |
| `MV_TTS` | Utilização do controle de transação (válido somente para a versão AXS). | N | baixa |
| `MV_TXCOFIN` | ⚠️ pré-2027: Alíquota de retenção/apuração da COFINS. | (vazio) | alta |
| `MV_TXCSLL` | Alíquota padrão de CSLL. | 1 | alta |
| `MV_TXMOENC` | Indica qual a taxa de moeda é utilizada para a geração do título de NCC quando da devolução de vendas. | (vazio) | baixa |
| `MV_TXPER` | Define a taxa de permanência diária gravada no contas a receber gerado pelo Faturamento. | 0 | baixa |
| `MV_TXPIS` | ⚠️ pré-2027: Alíquota de retenção/apuração do PIS. | (vazio) | alta |
| `MV_UFPST21` | Indique as UFs destinatárias para as operações enquadradas na Confaz 21/2011 | AC/AL/AP/BA/CE/DF/ES/GO/MA/MT/PA/PB/PE/PI/SE/RN/RO/RR | baixa |
| `MV_ULMES` | Data último fechamento do estoque | 19970101 | baixa |
| `MV_ULRESER` | Data da última atualização automática de reservas. | 02/05/99 | baixa |
| `MV_UNAT65` | Unidade de medida utilizada para cálculo do artigo 65 do RICMS PR. | KG | baixa |
| `MV_UNIAO` | Utilizado para identificar o código dado à Secretaria da Receita Federal para pagamento do Imposto de Renda. | UNIAO | baixa |
| `MV_USALOGP` | Identifica se utiliza o log de produto (T=Sim;F=Não). | .T. | baixa |
| `MV_VALDESP` | Indica que os valores referentes a despesas, frete e seguro, serão somados à base de cálculo sem rateio. | .F. | baixa |
| `MV_VALGRP` | Quanto .T. | .T. | baixa |
| `MV_VEBLQRG` | Determina se a consulta ao motivo do bloqueio de regra/verba está disponível em outras rotinas além da... | T | baixa |
| `MV_VEICICM` | Tratamento para cálculo da base de ICMS para veículos usados. | (vazio) | baixa |
| `MV_VENCIRF` | Data que gera o título de IRRF: emissão, vencimento ou contabilização. | V | alta |
| `MV_VENDPAD` | Vendedor padrão do sistema. | (vazio) | baixa |
| `MV_VL10925` | ⚠️ pré-2027: Valor máximo de pagamentos no período para dispensa da retenção PCC. | 5000 | alta |
| `MV_VLD_HOR` | Considera a validação no horário do agendamento do vendedor - FAT/ CRM. | T | baixa |
| `MV_VLDALMO` | Indica se deve validar existência do armazém destino do movimento. | S | baixa |
| `MV_VLDSBT` | Na exclusão de NFS-e, valida se ela já tem substituição. | .T. | alta |
| `MV_VLRETIN` | Valor mínimo para dispensar a retenção de INSS. | 29 | alta |
| `MV_VLRETIR` | Valor mínimo para dispensar a retenção de IRRF. | 10.00 | alta |
| `MV_VRETCOF` | ⚠️ pré-2027: Valor mínimo para retenção da COFINS. | (vazio) | alta |
| `MV_VRETCSL` | Valor mínimo para dispensar a retenção de CSLL. | 0 | alta |
| `MV_VRETPIS` | ⚠️ pré-2027: Valor mínimo para retenção do PIS. | (vazio) | alta |
| `MV_WMSNEW` | Utiliza novo conceito WMS (Movimentações e Estoque por endereço) | (vazio) | baixa |
| `MV_WNCALC` | Utilizado para informar qual diretório e arquivo são utilizados para a calculadora. | (vazio) | baixa |
| `MV_WNSCHED` | Utilizado para informar qual diretório e arquivo são utilizados para a agenda. | (vazio) | baixa |
| `MV_ZERASAL` | Indica se a rotina de Reprocessamento zera os saldos de períodos que já possuam os lançamentos... | N | baixa |

## 4. Novo controle de numeração de documentos fiscais

Fonte: `[novo-controle-de-numeracao-de-documentos 975771112]`. Estado: homologação interna, pedir novidades ao TDN.

Status para a 12.1.2510: não disponível. O pré-requisito é a release 12.1.2610. Não ofereça esta funcionalidade ao cliente em 2510.

### 4.1 Como funciona (resumo)
- Fornece numeração de nota de forma rápida e síncrona. A chamada é feita fora de processo transacional, e a numeração fica reservada até o fim da execução.
- Resultado da POC citada pelo TDN: 300.000 numerações. Processo antigo: 14.231 s. Processo novo: 507 s, cerca de 28 vezes mais rápido. É benchmark inicial, não garantia em campo.
- A série define a espécie e o modelo do documento. O vínculo fica na tabela AZZ (Tipos de Documento x Séries).
- Ativação pelo parâmetro MV_NUMINVO. Quando ativo:
  - MV_ESPECIE deixa de ser validado na geração de documentos fiscais;
  - MV_TPNRNFS deixa de ser validado na geração de documentos fiscais;
  - a numeração via SX5 deixa de ser usada. Tudo passa pela tabela SD9;
  - a SD9 não trabalha mais com talonário pré-gerado. Não há mais numerações "livres" esperando preenchimento.
- A tela de seleção de série mostra a espécie vinculada, e não mais o número.

### 4.2 Rotinas e configuração
- Cadastro: SIGAFAT > Atualizações > Cadastros > Espécies x Séries. Programa BACKOFFICE.FAT.DOCUMENTO.TPINVXSERIE (tabela AZZ).
- Na primeira abertura, a rotina carrega as espécies e séries de MV_ESPECIE. Com MV_ESPNFX5 ligado, também carrega a tabela SN da SX5.
- No menu do Faturamento: a rotina tem de ser adicionada manualmente. A partir da 12.1.2610 já vem no menu.
- O campo Default indica a série padrão da espécie.

### 4.3 Campos e índices citados
- AZZ: AZZ_FILIAL, AZZ_ESPECI (espécie, 5), AZZ_SERIE (série, 5), AZZ_DEFAUL (série padrão, 1 = sim, 2 = não), AZZ_PDV (número do PDV, 10), AZZ_DOCFIS (1 = fiscal, 2 = não fiscal), AZZ_PASTDT (dias retroativos permitidos: 0 só a data atual; 1 a 98 limite; 99 sem crítica).
- SD9: D9_KEYNF (chave de controle, evita concorrência na geração), D9_STATUS (1 liberado para uso; 2 usado; 3 inutilizada; 4 cancelada; só o status 1 serve a novo faturamento), D9_MODELO (modelo do documento).
- Índices AZZ: (1) FILIAL+ESPECI+SERIE+PDV; (2) FILIAL+ESPECI+DEFAUL+PDV; (3) FILIAL+DEFAUL+SERIE+PDV. Índice SD9 "B": FILIAL+CNPJ+SERIE+MODELO+STATUS+DTOS(DTUSO).

### 4.4 Cuidados
- Toda chamada precisa terminar com UnLockInvoice(). Sem ela, a execução não é confirmada no processo.
- MPCriaNumS é o ponto de apoio para a primeira chamada de uma numeração que ainda não existe no controle do License.
- Defina AZZ_PASTDT conforme a política de datas da empresa. Valor 99 remove qualquer crítica de retroatividade.
- Como a funcionalidade está em homologação interna, não há garantia de comportamento estável até a liberação oficial.
- Hoje (2510), o controle por SD9 existe com MV_TPNRNFS = 3. Vale a seção 2.4. O TDN cita vídeo "Controle de Numeração via SD9" (22/02/2022) e "Aumento da numeração das notas fiscais" (22/09/2022) `[videos 708108554]`.

## 5. Controle de dados protegidos (LGPD) no Faturamento

Fonte: `[controle-de-dados-protegidos-faturamento 525795932]`.

- Ajustes feitos no SIGAFAT para a Lei 13.709 (LGPD). O objetivo é proteger a privacidade e o livre desenvolvimento da pessoa natural. O texto da página ainda diz que a lei "entrará em vigor em agosto de 2020", o que está desatualizado. A lei já está em vigor.
- Rotinas com tratamento de dados pessoais: Cadastros (clientes, vendedores); Cenários de Venda (regras de desconto, bonificação, negócio, restrições de visita, metas, parceiros, contatos, prospects, grupos de representantes, estruturas de venda, contas de vendedores, regras de rodízio); Gestão de Contas (transferências de conta e seu log); Administração de Vendas (oportunidades, propostas, apontamentos, vendedores); Contratos (parcerias); Orçamentos (aprovações, bloqueio de margem); Pedido de Venda (análise de crédito, liberações, reservas); Consultas e Relatórios.
- Campos que o TDN marca com restrição de anonimização (não podem ser anonimizados, com justificativa):
  - SA1: A1_CGC (CPF/CNPJ do cliente; é chave com a tabela DES do TMS e sai nos documentos eletrônicos); A1_COD_MUN, A1_EST, A1_ESTADO, A1_IBGE, A1_MUN, A1_NOME, A1_PAIS, A1_PAISDES (obrigatórios nas obrigações acessórias).
  - SA4 (transportadora): A4_COD_MUN, A4_CODPAIS, A4_EST, A4_MUN.
  - SF2: F2_CHVNFE (chave da NF; usada na consulta de notas).
- Controle de acesso: o Administrador define quais usuários ou grupos veem dados pessoais. A configuração fica no SIGACFG, nos acessos 192 e 193 (Relação de Acessos x Rotina).
- Log de auditoria: registra alterações no dicionário e no cadastro de usuário, autenticações em rotinas com dados sensíveis e rejeições de acesso. A geração do log segue a página de Rotinas de Log e Auditoria, e a Política de Segurança (regras de auditoria).

## 6. Armadilhas e cuidados que o TDN aponta

Itens com impacto direto em serviços vêm primeiro.

1. ⚠️ pré-2027: PIS, COFINS e PCC (MV_*10925, MV_TXPIS, MV_TXCOFIN, MV_RATPIS, MV_RATCOF, MV_CTRETNF, MV_CFAREC, MV_CFEREC etc.) não valem a partir de 01/01/2027. Não proponha cálculo ou retenção desses tributos a partir dessa data.
2. ISS: MV_ALIQISS é o valor padrão (5). A alíquota real depende do município. Confira antes de implantar.
3. NFS-e excluída: MV_TIPOPRZ, MV_EXCNFS e MV_VLDSBT definem quando e como a NFS-e pode ser excluída. Confira o prazo do município antes de liberar exclusão ao usuário.
4. MV_NFS_JOB ligado sem job: a nota fica com "ZZ" e não pode ser excluída. Se não houver job FAXJOB, o parâmetro deve ser .F.
5. MV_FATTRAV: não usar junto com MT410TRV e M461TRV. Risco de deadlock. Aceita um único caractere (1 a 4).
6. Parâmetro de arredondamento ausente vale F (trunca). Confirme todos os MV_RND* antes de emitir a primeira nota.
7. MV_DELRES = T apaga a reserva junto com o pedido. F só muda o status. Escolha conscientemente.
8. Numeração: mudar MV_TPNRNFS, o modo de acesso da SX5 ou da SF2 sem planejamento pode gerar numeração repetida ou concorrente. O TDN não recomenda compartilhar a SF2. Use CHGX5FIL se a tabela 01 for exclusiva num SX5 compartilhado.
9. MV_FATGCGC: empresas, unidades ou filiais com o mesmo CNPJ compartilham a numeração quando o parâmetro é .T. Verifique o cadastro de empresas no sigamat.emp antes de ligar.
10. Metas de Vendas: a rotina está em homologação. Exige App_Environment e MultiProtocolPort=1 no appserver.ini.
11. Relatórios matr/fatr e Portal do Cliente antigo estão descontinuados. Não ensine esses caminhos em 2510. Use Smart View e a Central do Cliente.
12. MV_CFDNAF1 e MV_CFDNAF2 parecem trocados no TDN: a descrição de MV_CFDNAF1 cita notas gravadas no SF1, mas o conteúdo usa SF2 (e vice-versa). Teste antes de usar.
13. Divergência de nomes no TDN: Adapter EAI cita MV_EAIURL e MV_EAIPORT, enquanto a tabela cita MV_EAIURL2 e MV_EAIWS. Confirme na release.
14. MV_1DUPREF: o TDN pede conteúdo. Para não usar prefixo no título, informe duas aspas ("") no conteúdo, e não deixe o campo em branco.
15. MV_ESTADO: a sigla também serve para o NSU de Santa Catarina. Não mude por engano.
16. SERASA (IP23): precisa de MQSeries no servidor e reinício do AppServer. Teste em console antes.
17. Páginas com erro no TDN (sem versão publicada): Conceitos (raiz), Procedimentos (suporte e Git), Funções e Tabelas de Configurações, MV_FATGCGC. Não há conteúdo a estudar nelas.
18. Vários parâmetros têm apenas anexo PDF no TDN (MV_RELTLS, MV_PICTTEL, MV_IMPSIMP, MV_IMPRET, MV_DPISCOF, MV_SELTNEW). Não há texto para estudar nesta etapa.

## 7. Páginas lidas

Todas as páginas da lista abaixo foram lidas (pageId entre colchetes). As páginas sem conteúdo publicado estão marcadas.

- faturamento-raiz: [244427753] Faturamento - Protheus 12 (raiz, com a tabela de parâmetros).
- conceitos-faturamento: [514431936] Conceitos (sem versão publicada, só índice); [312163711] Fluxo Operacional; [312163702] Fluxo Operacional Faturamento (SIGAFAT, "CONTINUA"); [312163821] Fluxo Operacional Cont. (vazio); [341217149] Funcionalidades (SIGAFAT); [341217053] Adapter EAI; [341217080] Requisitos; [341217088] Procedimentos; [341217107] Monitor EAI; [341217160] Dados Técnicos; [341217200] Parâmetros da rotina; [341217172] Tabelas utilizadas.
- ciclo-de-vida-faturamento: [817634314] Ciclo de vida; [821568502] Portal do Cliente (31/10/2024); [817634349] Relatórios do Faturamento (31/10/2024).
- configuracoes-faturamento: [340367181] Configurações; [312163663] Parâmetros; [312163968] Configuração String de Dados IP23 (SERASA); [312163689] Duplicatas, Faturas e Doc. Saída; [514428014] Funções (sem versão publicada); [514428285] Tabelas (sem versão publicada); [312163757] # (parâmetros numéricos e P); [312163752] A; [312163905] B; [312163795] C; [312163910] D; [312163805] E; [312163839] F; [312163708] G; [312163881] H; [312163971] I; [312163764] J; [312163666] L; [312163913] M; [312163784] N; [312163812] O; [312163691] P; [312163875] Q; [312163972] R; [312163778] S; [312163986] T; [312163684] U; [312163940] V; [312163729] W; [312163742] Z; [312163974] Parâmetros de Arredondamento; [28575074] MV_ALIQICM; [59441683] MV_TIPCPDT; [6784021] MV_PDEVLOC; [6784025] MV_NFS_JOB; [6784019] MV_LIBACIM; [6784020] MV_DELRES; [6784023] MV_ALTCTR3; [235312018] MV_FATTRAV (criação, 11.80); [233753699] MV_FATTRAV (criação, 10.1.3); [142804418] MV_TPNRNFS; [142804396] MV_FATGCGC (sem versão publicada); [6790705] MV_CRDFORM; [312163865] Funções para Planilha Excel e subpáginas [312163721] Extenso, [312163868] FinNatOrc, [312163889] FinNatRea, [312163894] SldCliente, [312163900] RecMoeda, [312163817] SldReceber, [312163872] VlrFornece, [312163879] VlrCliente, [312163885] FinNatPrv, [312163767] SldBco, [312163787] SldPagar, [312163799] SldFornece, [312163724] Media, [341216755] xMoeda; [28574169], [36307625], [44401515], [44401519], [44401521], [73074393]: títulos de anexos PDF, sem texto para estudo.
- controle-de-dados-protegidos-faturamento: [525795932] Controle de Dados Protegidos (LGPD).
- novo-controle-de-numeracao-de-documentos: [975771112] Novo Controle de Numeração de Documentos Fiscais.
- metas-de-vendas-gerencial: [856942788] Metas de Vendas Gerencial.
- procedimentos-faturamento-suporte: [655646342] Procedimentos (sem versão publicada); [1160034164] Git para os fontes do Protheus (sem versão publicada).
- videos-how-to-e-webinar-disponiveis-desc: [708108554] Vídeos How To e Webinar (descontinuada desde 19/05/2023).
