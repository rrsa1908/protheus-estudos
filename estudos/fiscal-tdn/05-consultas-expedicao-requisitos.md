# Fiscal no TDN (P12): consultas, expedição contínua e especificações de requisitos

Fonte: TDN, seções baixadas em 23/12/2026 (`notas-tdn/fiscal-20261223/secoes/`). Leitor: consultor de implantação 12.1.2510, serviços e reforma tributária. Nada foi conferido em ambiente Protheus. O número entre colchetes é o pageId.

## 1. Consultas e relatórios

Escopo: ramos Consultas, Relatórios e Outras Ações do menu. Várias páginas-índice estão vazias ou em rascunho (Outras Ações [270094017] não traz conteúdo).

### 1.1 Smart View (Consultas) [790641437]

Pré-requisitos: Lib Label 20230918 ou superior, dicionário igual ou acima do último pacote de Expedição Contínua e Smart View configurado. Campos sensíveis saem ofuscados (LGPD). Cada tema tem objeto de negócio, visões e às vezes tabela dinâmica ou relatório.

| Rotina | O que mostra | Uso para serviços/reforma | pageId |
|---|---|---|---|
| FISSV002 ISS | SF3 + SFT: apuração de ISS, entradas com ISS, saídas com ISS por tipo de pagamento, conferência por código de serviço e alíquota | Principal consulta de ISS. Substitui MATR990, MATR912, MATR914, FISR021 e FISR060 (não é de-para). Filtra por livro, UF e município | 791841233, 773514948 |
| FISSV001 RPS | RPS com SF3, SFT, SF2, SD2, SA1, SB1, código de serviço, ISS retido e retenções federais | Conferir RPS antes de gerar NFS-e. Traz valores de PIS/COFINS (⚠️ conferir: PIS/COFINS extintos em 2027). Substitui MATR968 | 791840546, 780028674 |
| FISSV022 Listagem de Conferência de Tributos | Tributos do configurador (F2B, F2D, CJ2, SFT): base, alíquota, valor, incidência | Principal conferência de CBS/IBS calculados pelo FISA170. Filtra por código de tributo. A lista de campos publicada tem CST PIS/COFINS (⚠️ conferir: PIS/COFINS extintos em 2027) e não mostra cClassTrib | 821580859, 821584784 |
| FISSV015 Movimentos | Entradas e saídas (listTaxed) | Substitui MATR920 e MATR930 | 792425840, 778788762 |
| FISSV004 SFT genérico | Livro fiscal por item (SFT + CDA): ICMS, IPI, fundos | Conferência por item. Serve pouco para serviço puro | 791845544, 765351249 |
| FISSV003 Bloco H | Inventário do SPED Fiscal | Baixo uso em serviços | 791842888 |
| FISSV005 a 009, 017 a 021 EFD Contribuições | F0T, SFT agrupado e individual, CL2 (F100/F130), CF4, CFA, CIE, F3J, F3O, F3P | Só para fatos até 31/12/2026 (⚠️ conferir: PIS/COFINS extintos em 2027). O RDMake do FISR101 está previsto para 31/12/2026 | 841184226 |
| FISSV012 Retidos na fonte | Tabela CKY: PIS e COFINS retidos | Só até 2026 (⚠️ conferir: PIS/COFINS extintos em 2027) | 793183347, 782308701 |
| FISSV010 / 011 CIAP | Bens e apropriações de crédito de ICMS | Não se aplica a serviço puro | 791188669 |
| FISSV013 CAT 207 | Crédito acumulado de ICMS (SP) | Não se aplica | 792427019 |
| FISSV014 / 016 FCI | Conteúdo de importação | Não se aplica | 793183384, 792427625 |
| FISSV023 BP-e | Conferência de bilhete de passagem | Só transporte | 900739643 |

### 1.2 Livros Oficiais [635558729]

As rotinas entram no menu Relatórios/Livros Oficiais. Várias exigem inclusão manual pelo Configurador.

**Livros e relatórios de ISS**

| Rotina | O que mostra | Uso para serviços | pageId |
|---|---|---|---|
| MATR914 | Registro de Apuração de ISS modelo 3 (SF3, entradas e saídas; decendial, quinzenal ou mensal; quebra por alíquota; guias próprio e retido) | Livro de ISS. Descontinuado desde 31/10/2024. Parâmetros: MV_MT914SR, MV_LJLVFIS, MV_ALIQISS, MV_914ICM, MV_MR914AB/EN | 662405807 |
| MATR990 | Registro de Notas Fiscais de Serviços Prestados, modelo 51 (São Paulo; só saídas) | Descontinuado desde 31/10/2024. Parâmetros: MV_ESTADO, MV_CIDADE, MV_VRETISS | 697256146 |
| MATR976 | Registro de ISSQN modelo I (Florianópolis) | Exige os termos MTR976AB.TRM e MTR976EN.TRM no \SYSTEM | 662408313 |
| FISR031 DRISS | Retenção de ISS do DF por alíquota e fornecedor (SF3, SA2) | Tomador no DF | 641446057 |
| FISR021 Extrato de retenções de ISS | SFT + SE2; publicado em Listagem de Conferência | Descontinuado desde 31/10/2024. Parâmetros: MV_EMIENT, MV_VAL912, MV_F3RECIS. O ISS retido exige os dados de cobrança na aba impostos do documento de entrada | 691464889 |

Para rotina descontinuada, o TDN manda usar o FISSV002.

**Outros livros oficiais**

| Rotina | O que mostra | Uso para serviços/reforma | pageId |
|---|---|---|---|
| MATA982 | Comprovante anual de retenção PIS/COFINS/CSLL/IR (SA2, SE2, SE5) | Útil a tomador de serviço. ⚠️ conferir: PIS/COFINS extintos em 2027 | 692921856 |
| APUICMS (modelo P9) | Registro de apuração de ICMS | Só ICMS | 653162377 |
| GI-ICMS | Operações interestaduais | Não se aplica | 662069964 |
| MATR940B | ICMS-ST de MG | Não se aplica | 697258202 |
| Processamento de dados | Regime especial; descontinuado | Não se aplica | 708115006 |
| MATR909 e cadastros | Livro do selo de controle (IPI) | Não se aplica | 640689605 |
| MATR933 | Transfer pricing | Só importação com vinculada | 641678661 |
| MATR936 | Estoque de agrotóxicos | Não se aplica | 641454328 |

### 1.3 Listagem de Conferência [635557238]

| Rotina | O que mostra | Uso para serviços | pageId |
|---|---|---|---|
| FISR080 | IRRF, INSS, CSLL, PIS e COFINS retidos no faturamento (SE1, SE5) | **Alto.** IRRF, INSS e CSLL só aparecem com título totalmente baixado. PIS/COFINS saem proporcionais (F600). INSS segue a emissão. MV_MTBXF6 exclui motivos de baixa quando MV_BR10925 = 1. ⚠️ conferir: PIS/COFINS extintos em 2027 | 552567579 |
| FISR070 | INSS, ISS, IRRF, PIS, COFINS, CSLL retidos nas entradas (SF1, SE2, SA2) | **Alto** para tomador. Filtra por data de digitação. ⚠️ conferir: PIS/COFINS extintos em 2027 | 697256054 |
| FISR021 | Extrato de retenções de ISS | Ver 1.2 | 691464889 |
| MATR920 | Listagem para transcrição de entradas e saídas; descontinuada desde 31/10/2024 | Usar FISSV015 | 672569065 |
| Lançamentos da apuração de ICMS | Descontinuada desde 31/10/2024 | Não | 697257721 |
| FUNRURAL | Contribuição rural | Não | 662071416 |
| FISR049, FISR043, FISR028, FSR004 | Créditos, crédito presumido, estorno e ICMS complementar | Só ICMS | 662068776, 647702583, 697257724, 697256674 |
| Regimes estaduais e setoriais (FISR022, FISR040, FISR003, FISR013, FISR041, FISR044, VAF-MG, DIAT-SC) | Antecipação, Desenvolve-BA, DMD-BA, CFEM, Invest-ES, TFRM-MG, VAF, crédito presumido SC | Não se aplica a serviço puro | 641459128, 697256887, 662072715, 641834323, 697258378, 662415985, 639956304, 699813393 |
| FISR026 CAT207 | Removido do menu na 12.1.2410, fonte descontinuado na 12.1.2510 | Usar FISSV013 | 625453930 |

### 1.4 Dashboard Fiscal [719662649]

- Pré-requisito documentado: release 12.1.33 ou superior. A página remete ao guia do Dashboard Backoffice para a configuração (não está nesta seção).
- Tabelas: A1N a A1R (tipos, cards, gráficos, visões), SF2, SD2, SF3, SFT.
- Uso: menus Gerenciar Cards e Gerenciar Gráficos (incluir, status habilitado, informações e filtros).
- Cards: ICMS [719662819], IPI [720349069], ISS [720359440], PIS [721003883], COFINS [721003889]. Gráfico: DIFAL de saída por UF [719662825].
- Não há card de CBS/IBS nesta seção. O card de ISS mostra base e valor de entradas e saídas.
- Os cards ignoram notas canceladas, denegadas e inutilizadas.
- Cards de PIS/COFINS: ⚠️ conferir: PIS/COFINS extintos em 2027.

### 1.5 Outros países

Peru: registro de compras FISR012 [525033484], vendas FISR011 [528470423], consignações FISR009 [793208497], conta 34 ATFR033A [544201476]. Equador: certificado de retenção FISA015 [563939116]. Fora do escopo Brasil.

## 2. Expedição Contínua

### 2.1 Como ler

- Página de correções [525823851]: pacote **Backoffice** com data de corte **07/12/2026**. Os pacotes saem da página quando há novo repositório no Portal do Cliente.
- A tabela vem repetida várias vezes na página. Após deduplicar: **2394 itens** de 2023 a 07/12/2026 (2023: 402; 2024: 630; 2025: 695; 2026: 667).
- A classificação por tema é automática, pelo título. Pode haver item no tema errado ou item relevante dentro de "outros".
- Pacotes de dicionário [527848712]: tabela 2.3.
- Páginas de dicionário de Classificação Tributária [784782300] e [784782255]: rascunho, sem acesso.

**Contagem dos temas não listados**

| Tema | Itens |
|---|---|
| Outros Brasil (ICMS, IPI, apurações, telas, performance etc.) | 1173 (dos quais 103 citam Configurador de Tributos/FISA170) |
| SPED (EFD ICMS/IPI, EFD Contribuições, ECF, blocos) | 294 |
| Outros países | 775 |

Listados abaixo (sem repetir títulos): reforma 56, ISS-serviços 44, retenções 38, NFS-e 7, Reinf 5.

Itens de 2027 em diante que citem PIS/COFINS: ⚠️ conferir: PIS/COFINS extintos em 2027. Os itens de retenção e EFD abaixo tratam de fatos anteriores.

### 2.2 Correções (data de publicação)

| Data | Rotina | O que mudou (ID da issue) | Tema |
|---|---|---|---|
| 07/12/2026 | FISA311 | Layout FISA311 IM Campinas incompativel. (DJOBRIG-2762) | ISS-serviços |
| 04/12/2026 | — | confxfis duplicidade de ibs cbs na base do ISS (DSERFISE-22510) | reforma |
| 04/12/2026 | — | manutenção sped fiscal registro 0150 gerado incorretamente na emissão de nota de débito do tipo 7 perda de estoque. (DJOBRIG-4578) | reforma |
| 04/12/2026 | MATA103 | MATA103 cbs ibs via JSON não integrados no execauto corretamente. (DSERFISE-20202) | reforma |
| 03/12/2026 | — | P12.2510 legislação simples nacional recolhimento cbs ibs (DSERFISE-21087) | reforma |
| 01/12/2026 | — | Analise clp legislação nt 2025.002 ajuste de grupo de tags gcompet. (DSERFISE-19850) | reforma |
| 27/11/2026 | FISA170 | FISA170 ibs cbs somando na base de cálculo do csll com modelo híbrido. (DSERFISE-22111) | reforma |
| 24/11/2026 | — | Tes configurada para não gerar livros está gerando dados nas tabelas SFT e SF3 quando há IBS/CBS (DSERFISE-20830) | reforma |
| 19/11/2026 | — | Extfisxtaf Error.Log Na Execução Da Rotina Do Extrator Fiscal Para Os Layouts Da Efd Reinf. (DJOBRIG-4185) | Reinf |
| 17/11/2026 | FISA170 | Fisa170 Ibs Cbs Somando Na Base De Cálculo Do Irrf Com Modelo Híbrido. (DSERFISE-21556) | reforma |
| 09/11/2026 | — | Error.Log Na Consulta De Nf De Entrada Nota De Crédito Por Devolução Total De Venda No Módulo Fiscal (DSERFISE-21181) | reforma |
| 09/11/2026 | — | ZFM REFTRIB LEGISLAÇÃO CRIAÇÃO DO CAMPO F2Q NSUFRA NO CADASTRO DE COMPLEMENTOS FISCAIS NT 2025.002 RTC (DSERFISE-19856) | reforma |
| 23/10/2026 | FISA001 | FISA001 Devolução Fora Do Período Não Considera O Valor Total Da CPRB Na Exclusão Para O Mesmo Código De Atividade (DJOBRIG-3237) | retenções |
| 23/10/2026 | FISA095 | FISA095 - Desbloqueio para alteração do Campo CLK_CODNBS (DSERFISE-19922) | ISS-serviços |
| 22/10/2026 | — | Callconfig Consulta Padrão Código De Iss Ccq (DSERFISE-19241) | ISS-serviços |
| 15/10/2026 | — | Limite Retenção Do Inss Cumulatividade Dentro Do Periodo e Outras Correçoes (DSERFISE-18674) | retenções |
| 13/10/2026 | FISA311 | LEGISLAÇÃO FISA311 ARQUIVO SPISS ARQUIVO GERADO COM NFS DE FORNECEDORES SITUADOS EM CAMPINAS SP (DJOBRIG-3670) | ISS-serviços |
| 07/10/2026 | MATA103 | MATA103 MANUTENÇÃO ALTERAÇÃO DO ISS NA LINHA DO ITEM NÃO FAZ A MODIFICAÇÃO DESTE TRIBUTO NA ABA IMPOSTOS. (DSERFISE-20228) | ISS-serviços |
| 29/09/2026 | — | CLASSIFICAÇÃO TRIBUTÁRIA CENÁRIO NÃO RETORNA IBS CBS (DSERFISE-19903) | reforma |
| 10/09/2026 | FISA170 | FISA170 O CÁLCULO DO IBS E CBS SÃO APAGADOS AO INFORMA NATUREZA NO DOCUMENTO DE ENTRADA (DSERFISE-18819) | reforma |
| 28/08/2026 | FISA001 | FISA001 APURAÇÃO DO EFD NÃO ESTÁ CALCULANDO CPRB NA FILIAL (DJOBRIG-3042) | retenções |
| 28/08/2026 | — | Classificação Tributária para atendimento à Reforma Tributária (DSERFIS4-3678) | reforma |
| 27/08/2026 | — | LEGISLAÇÃO SPED FISCAL CONSIDERANDO NOTA FISCAL DE SERVIÇO COM ESPÉCIE DPS (DJOBRIG-1895) | NFS-e |
| 26/08/2026 | — | REGRA DE BASE DE CÁLCULO DO IBS CBS DEDUZ DE FORMA INDEVIDA O ICMS DESONERADO EM OPERAÇÃO SUFRAMA NO CENÁRIO HÍBRIDO (DSERFISE-18613) | reforma |
| 18/08/2026 | MATXFIS, FISA170 | MATXFIS VALOR ISS CALCULADO PELO FISA170 ESTÁ DESCONTANDO DA BASE DO CSLL RETIDO APLICADO PELO LEGADO. (DSERFISE-14392) | ISS-serviços |
| 13/08/2026 | — | Alíquota de ISS via Regras de Códigos de Prestação de Serviço (DLOGTMS02-31919) | ISS-serviços |
| 08/08/2026 | FISA093, FINANCEIRAS | DSERFIS1-CAPEX-224 - FISA093 - ISS - Instituições Financeiras - Implementação Novo Browse Smartx | ISS-serviços |
| 08/08/2026 | — | DMS OSASCO SP NOVA OPÇÃO DE GERAÇÃO EM TXT OU CSV NO LAYOUT PARA DEMAIS CONTRIBUINTES (DJOBRIG-117) | ISS-serviços |
| 07/08/2026 | — | Operando de integração com IBS/CBS não funcionando corretamente / Rejeição 1026 na SEFAZ (Base de cálculo do IBS/CBS incorreta) (DSERFISE-18088) | reforma |
| 07/08/2026 | — | RETENÇÃO INSS NÃO RESPEITA REGRA DE LIMITAÇÃO DE TRIBUTO NO CONFIGURADOR TRIBUTOS (DSERFISE-17503) | retenções |
| 07/08/2026 | FISA090 | DSERFIS1-CAPEX-158 FISA090 - Bitributação do ISS - Implementação Novo Browse Smartx | ISS-serviços |
| 07/08/2026 | — | ENTEGOV PERCENTUAL DE REDUÇÃO DE ALÍQUOTA E NOVO DADO ADICIONAL (DSERFISE-17684) | reforma |
| 07/08/2026 | MATA103 | MATA103 VALOR DO IBS CBS NAO ATUALIZA AO ALTERAR BASE DE CALCULO MANUALMENTE (DSERFISE-17782) | reforma |
| 07/08/2026 | — | Calculo e Cumulatividade IRPF 2026 via Doc. Entrada / RETORNO DE COMPLEMENTO DE PREÇO NÃO CALCULA IBS CBS CONFORME NOTA DE ORIGEM (DSERFISE-17565) | reforma |
| 07/08/2026 | — | EFDCON - Ajuste de PIS/COFINS e CPRB Facilitador (Opção de excluir) (DJOBRIG-1622) | retenções |
| 06/08/2026 | CFGTRIB | Remoção do Imposto de Importação (I.I) na alteração do Tipo de Operação/ Recalculo base do IBS/CBS ao alterar alíquota/valor do… (DSERFISE-16707) | reforma |
| 06/08/2026 | FISA052 | DSERFIS1-CAPEX-139 FISA052 - Alíquotas do ISS - Implementação Novo Browse Smartx | ISS-serviços |
| 06/08/2026 | — | Escrituração de livros para nota de compra/venda governamental com IBS/CBS (DSERFISE-17602) | reforma |
| 05/08/2026 | — | NFSe - Ajuste nos valores do arquivo de Serviços Tomados de Prestadores de Outro Município - Sorocaba/SP (DJOBRIG-1550) | NFS-e |
| 04/08/2026 | — | Calculo do CBS e IBS na nota fiscal complementar (DTRADE-12099) | reforma |
| 29/07/2026 | — | Informando o código do cliente ao invés do fornecedor na Nota de Débito com Tipo de Complemento 7 = Perda de Estoque (DSERFAT2-7298) | reforma |
| 24/06/2026 | — | Relatório SmartView "Consulta ISS" filtrando o período apenas por entrada (F3_ENTRADA) (DSERFISE-13128) | ISS-serviços |
| 11/06/2026 | MATA963 | DSERFIS1-CAPEX-73 MATA963 - Relacionamento de Código de Serviço - Implementação Novo Browse Smartx | ISS-serviços |
| 10/06/2026 | — | ISS - Sorocaba - Erro Na Geração Do Campo 28 Local De Prestação De Serviço (DJOBRIG-1942) | ISS-serviços |
| 11/05/2026 | — | CFOP incorreto na Nota de Crédito - Tipo 3 - Retorno por Recusa ou Não Localização (DSERFISE-16157) | reforma |
| 06/05/2026 | FISA170 | FISA170 - Gerar IBS/CBS na nota fiscal de devolução de venda, conforme cClasstrib 410031 NT 2025.002 - Versão 1.31 (DSERFISE-16660) | reforma |
| 29/04/2026 | — | EFDCON - LC 224/2025 e NT 012/2026 Ajuste de PIS/COFINS e CPRB (DJOBRIG-1284) | retenções |
| 20/04/2026 | — | Sistema não faz a exclusão dos valores de retenção do PIS e COFINS quando zera a base dos impostos no documento de entrada (DSERFISE-15211) | retenções |
| 27/02/2026 | — | Arredondamento PCC (Retenção - Apuração) acarreta rejeições E0694 e E0696 por diferença de um centavo (legado-TES) (DSERFISE-15869) | retenções |
| 20/02/2026 | — | Implementação do cálculo de IRRF autônomo Configurador de Tributos (DSERFIS4-3208) | retenções |
| 05/02/2026 | — | Arredondamento PCC (Retenção - Apuração) acarreta rejeições E0694 e E0696 por diferença de um centavo (DSERFISE-15594) | retenções |
| 03/02/2026 | FISA170 | FISA170 - Gerar IBS/CBS na nota fiscal de devolução conforme cClasstrib 410031 NT 2025.002 - Versão 1.31 (DSERFISE-14789) | reforma |
| 23/01/2026 | FINANCEIRAS | Backend Frontend: Descida para Master TIT Visão de Retenções Financeiras (DTRIPRO-1727) | retenções |
| 02/01/2026 | — | Base do IBS e CBS deduzindo o icms mesmo quando escriturado como isento (DSERFISE-14488) | reforma |
| 29/12/2025 | — | Problema em arredondamento nos impostos IBS/CBS (DSERFISE-14021) | reforma |
| 16/12/2025 | — | Integração do CBS e IBS com o Logix (DTRADE-11942) | reforma |
| 15/12/2025 | — | Nota fiscal de importação de forma Hibrida com Bloqueio de estoque ativado gera rejeição 029 não grava o cClasstrib no XML (DSERFISE-14367) | reforma |
| 04/12/2025 | — | Carga Automática da CBS e IBS não respeita tamanho do campo LOJA para Participante (DSERFISE-13414) | reforma |
| 26/11/2025 | — | Débitos Técnicos - [TSI CBS/IBS] Gravação dos novos tributos | reforma |
| 24/11/2025 | FISA170 | Adequação do Configurador de Tributos (FISA170) para cadastro do Indicador de Operação (IndOp) (DSERFIS4-2969) | reforma |
| 23/11/2025 | — | Parâmetro Tipo de Movimento aberto pra edição e não preenchido no Smartview do Card Detalhamento por UF do Dashboard de Reforma… (DTRIPRO-1521) | reforma |
| 22/11/2025 | — | DTRIPRO_CAPEX-711 DT - Merge e compatibilização de fontes da feature Painel da Reforma | reforma |
| 21/11/2025 | — | DTRIPRO_CAPEX-721 DT Backend: Visão Reforma Tributária - Card Detalhamento por Estado UF | reforma |
| 20/11/2025 | — | Não conformidade na carga do IBS/CBS no configurador de tributos (DSERFISE-13925) | reforma |
| 18/11/2025 | — | Atualização em Produção dos Fontes e Dicionário da Tabela de Crédito Presumido da Reforma Tributária (DSERFIS4-2687) | reforma |
| 17/11/2025 | — | Problema na gravação com mais de 2 itens com cálculo de IBS e CBS (DSERFISE-14178) | reforma |
| 17/11/2025 | FINAL | EXCLUSÃO DO ICMS-ST RETIDO ANTERIORMENTE DA BASE DE CÁLCULO DO PIS E COFINS - CLIENTE CONSUMIDOR FINAL (DSERFISE-12962) | retenções |
| 12/11/2025 | — | DTRIPRO_CAPEX-517 DT Backend Reforma Tributária - Card Evolução Tributária Mensal. | reforma |
| 03/11/2025 | FISA311 | FISA311 - Arquivo não é gerado quando é utilizado banco ORACLE (DSERFIS1-38625) | ISS-serviços |
| 03/11/2025 | FISA205 | FISA205 - Registro 20 do IPM Fiscal, Valor retido não é preenchido corretamente (DSERFIS1-38680) | retenções |
| 29/10/2025 | — | DTRIPRO_CAPEX-519 DT Backend: Reforma Tributária - Distribuição de Tributos | reforma |
| 22/10/2025 | — | Backend: Reforma Tributária - Total de Tributos RT cenário Real (2026/2027) | reforma |
| 21/10/2025 | — | Backend: Adequação do Extrator para CBS, IBS e IS | reforma |
| 20/10/2025 | — | Inclusão dos valores do operando legado CPRB como referência no Configurador de Tributos (DSERFIS4-2851) | retenções |
| 10/10/2025 | — | Cálculo do CBS e IBS incorretos quando o tributo da carga automática é calculado com outros impostos (DSERFISE-13255) | reforma |
| 10/10/2025 | — | Criação de novos IDs para Tributos da Reforma Tributária. (DSERFIS4-2782) | reforma |
| 22/09/2025 | — | DTRADE-11723 Reforma Tributária - Criação dos campos para CBS e IBS | reforma |
| 18/09/2025 | — | Backend Reforma Tributária Card Total Tributos | reforma |
| 10/09/2025 | — | Backend: Reforma Tributária - Carga Tributária Reforma (2026) | reforma |
| 09/09/2025 | — | Erro na carga de CBS/IBS quando há alguma regra de cálculo que o código comece com TR (DSERFISE-13364) | reforma |
| 03/09/2025 | — | Reforma Tributária - Carga Inicial de Regras de IBS e CBS - Integração Datasul | reforma |
| 02/09/2025 | — | Proteções da NT2025.002 (DSERFIS4-2561) | reforma |
| 19/08/2025 | — | Dedução incorreta do ISS da base do PIS/COFINS/CSLL retidos com PIS/COFINS apuração (DSERFISE-12624) | ISS-serviços |
| 19/08/2025 | — | Protheus - Adequação do RDMAKE Padrão para a Reforma Tributaria Novos Impostos IBS, CBS e IS (DSERTSS1-27434) | reforma |
| 14/07/2025 | FISA052 | CLASSIFICAÇÃO DE NFS ESTORNADA NÃO CONSIDERA ALIQUOTA DE ISS DA ROTINA FISA052 (DSERFISE-11347) | ISS-serviços |
| 14/07/2025 | — | TAGs do XML - Implementação de atributos do cClassTrib e da Redução de Alíquota (DSERFIS4-2314) | reforma |
| 08/07/2025 | — | Adequação do Configurador de Tributos aos Códigos de Classificação Tributária do IBS, CBS e IS (DSERFIS4-2243) | reforma |
| 11/06/2025 | — | Configuração de ISS retido por município não é respeitada ao alterar local na Apuração ISS/INSS (DSERFISE-12367) | ISS-serviços |
| 28/05/2025 | — | Não permite utilizar a tabela CCQ como consulta padrão no campo CIO_CODISS (DSERFISE-12074) | ISS-serviços |
| 16/05/2025 | — | Cumulatividade IRRF não ocorre devidamente quando MV_AGLIMPJ = 3 e compartilhamento da SE2 = C E E (DSERFISE-11852) | retenções |
| 13/05/2025 | — | Erro nos livros fiscais ao informar o ISS isento utilizando o Configurador de Tributos (DSERFISE-12140) | ISS-serviços |
| 25/04/2025 | — | Atualização: Visão ICMS / ISS - Totvs Inteligência Tributaria (DTRIPRO-575) | ISS-serviços |
| 24/04/2025 | — | Alteração de valores de PIS/COFINS/CSLL após realizar o reprocessamento. (DSERFISE-11926) | retenções |
| 16/04/2025 | — | Sistema não calcula o CPRB utilizando a tabela de Código de Atividade. (DSERFISE-11832) | retenções |
| 04/04/2025 | — | Backend: Visão ISS - Card Valor Recolhido por Município | ISS-serviços |
| 04/04/2025 | — | Backend: Visão ISS - Card Total do Imposto | ISS-serviços |
| 03/04/2025 | — | Backend: Visão ISS - Card Detalhamento das Operações | ISS-serviços |
| 02/04/2025 | — | Backend: Visão ISS - Definição de Modelo de Dados | ISS-serviços |
| 01/04/2025 | — | SmartView: Visão ISS - Detalhamento das Operações. | ISS-serviços |
| 11/03/2025 | — | Ajuste Objeto de Negócios SmartView - Retenção na fonte PIS e COFINS | retenções |
| 06/03/2025 | — | Reteste e Ajuste fiscal.sv.fis.rps.tlpp | NFS-e |
| 19/02/2025 | — | DCTF - Sistema não gera CIDE quando Código Receita 0422 - IRRF informado no parâmetro MV_DCTFEXC. (DSERFIS1-36441) | retenções |
| 07/02/2025 | FISA005 | EFDCON - FISA005 Importação Códigos EFD CPRB (DSERFIS1-36788) | retenções |
| 22/01/2025 | — | Data de vencimento da guia de apuração de ISS incorreta (DSERFISE-11130) | ISS-serviços |
| 20/12/2024 | — | Incluído novos IDs de Tributo da Reforma Tributária no Configurador de Tributos | reforma |
| 06/12/2024 | — | Inconsistência type mismatch on + on FISXISS na geração de nota fiscal de serviço de reentrega. (DLOGTMS02-27489) | NFS-e |
| 04/12/2024 | — | EFDCON - A100 campo 13 IND_PGTO gerando errado quando tem origem do SIGALOJA com um item de entrega e um de serviço modelo RPS (DSERFIS1-34937) | NFS-e |
| 04/12/2024 | — | Base do INSS fica negativa ou é dividido em itens que não possuem a base do imposto ao alterar a base de calculo na aba Impostos (DSERFISE-9946) | retenções |
| 02/12/2024 | — | Base do IRPF com cumulatividade com redução da base no cadastro de natureza (DSERFISE-10997) | retenções |
| 13/11/2024 | — | Base de Cálculo do IRRF não é considerada na inclusão de nota fiscal (DSERFISE-10335) | retenções |
| 13/11/2024 | — | Refatoração de query no objeto de negocio fiscal.sv.fis.rps para SmartView - Debito Técnico | NFS-e |
| 11/11/2024 | — | Não ocorre a cumulatividade do IRRF para pessoa física entre as filiais com mesmo CNPJ raiz (DSERFISE-10268) | retenções |
| 03/10/2024 | — | Cálculo incorreto do IRRF quando rateado entre mais de um CPF (DSERFISE-10257) | retenções |
| 13/09/2024 | — | Sistema utiliza alíquota incorreta ao calcular ISS pela TMSA040IMP (DLOGTMS02-26905) | ISS-serviços |
| 05/09/2024 | — | Smart View Performance Recibo Provisório de Serviço e Consulta de ISS | ISS-serviços |
| 26/08/2024 | — | Sistema não aplica o desconto sobre a base da CPRB (DSERFISE-9848) | retenções |
| 19/08/2024 | — | ALTERAÇÃO DA CONSULTA PADRAO DO CAMPO CIX_CODISS NÃO REFLETE NO CONFIGURADOR DE TRIBUTOS (DSERFISE-9767) | ISS-serviços |
| 14/08/2024 | — | Smart View Consulta ISS gerando em Branco (DSERFISE-9817) | ISS-serviços |
| 05/07/2024 | — | REINF - Extração fiscal gravando o CPF do participante no campo de CNPJ para produtor rural (DSERTAF2-19667) | Reinf |
| 18/06/2024 | — | Apuração do ISS não demonstra valores retidos de ISS das notas de saída (DSERFISE-9586) | ISS-serviços |
| 10/06/2024 | MATA103 | Inclusão de Nota de Importação pelo MATA103 está validando as configurações do IRPF mesmo o fornecedor sendo tipo X (DSERFISE-9535) | retenções |
| 23/05/2024 | — | Ajuste para identificar calculo do IRPF (DSERFISE-9405) | retenções |
| 22/05/2024 | MATA950 | MATA950 - Arquivo DMS OSASCO gerando com erro de estrutura (DSERFIS1-35412) | ISS-serviços |
| 13/05/2024 | — | Nota conjugada modelo 55 com ISS deve ser considerada na apuração de ICMS (DSERFISE-8479) | ISS-serviços |
| 07/05/2024 | — | Vencimento do ISS não considera data da emissão do documento de entrada. (DSERFISE-9166) | ISS-serviços |
| 15/03/2024 | FISA312 | FISA312 - Adequação para que a rotina FISA312 considere pagamentos referente regime de competencia e o processamento selecionando… (DSERFIS1-33638) | reforma |
| 06/02/2024 | — | Alíquota do IRRF PF incorreta ao visualizar documento de entrada (DSERFISE-8949) | retenções |
| 18/01/2024 | — | MP 1185/2023 - somar o valor do crédito presumido de ICMS (subvenção) a base do PIS/COFINS e do CPRB (DSERFISE-8796) | retenções |
| 15/01/2024 | — | Ao incluir uma Nota Fiscal com FUNRURAL (INSS, GILRAT, SENAR), onde haja um desconto na linha do item, o GILRAT some da aba… (DSERFISE-8642) | retenções |
| 29/12/2023 | — | Retenção Imposto de Renda Tabela Progressiva Empresário Individual (DSERFISE-8716) | retenções |
| 27/12/2023 | MATA410 | Planilha de calculo do pedido de venda MATA410 não apresentava valores de despesa na base do CPRB (DSERFISE-8478) | retenções |
| 14/11/2023 | — | Valor de IRPF na baixa do titulo incorreto quando há configuração de dedução simplificada (DSERFISE-8415) | retenções |
| 27/10/2023 | — | Painel de Agendamento gerando Alíquota de ISS incorreta na cotação (DLOGTMS02-24743) | ISS-serviços |
| 27/10/2023 | — | DCTF - Remoção das Informações do Código de receita 0561 IRRF e outros (DSERFIS1-33591) | retenções |
| 05/10/2023 | — | Campo de Fornecedor de ISS em branco no documento de entrada (DSERFISE-8020) | ISS-serviços |
| 28/09/2023 | — | Retenções na Fonte (PIS e COFINS) - EFD Contribuições | retenções |
| 27/09/2023 | — | RPS - Recibo Provisório de Serviços | NFS-e |
| 27/09/2023 | — | ISS - Registro de Apuração de ISS para notas fiscais de entrada e saída | ISS-serviços |
| 31/08/2023 | — | Apuração de ISS não presenta município quando NF é gerada pelo TMS (DSERFIS4-511) | ISS-serviços |
| 22/08/2023 | MATA466N | Na inclusão de nota de crédito ao fornecedor na rotina MATA466N o saldo não é atualizado na tabela D14 (DLOGWMSMSP-14688) | reforma |
| 18/08/2023 | — | Dedução simplificada do IRRF (DSERFISE-7444) | retenções |
| 17/08/2023 | — | BiTributação de ISS em uma nota de entrada, quando altera o Município na aba APURAÇÃO ISS/INSS soma na Duplicatas o valor (DSERFISE-7737) | ISS-serviços |
| 15/08/2023 | — | APURAÇÃO DO SIMPLES NACIONAL CONSIDERANDO RECEITA DE ENQUADRAMENTO INCORRETA PARA ICMS E ISS (DSERFISE-7809) | ISS-serviços |
| 14/07/2023 | — | Ajustes Reinf 2.1.2 Nota Técnica 02/2023 | Reinf |
| 21/06/2023 | — | Ambiente desatualizado EFD REINF 2.1.2 - Rollback | Reinf |
| 15/06/2023 | — | GISS Online - Tratativa para DV da Inscrição municipal (DSERFIS1-33159) | ISS-serviços |
| 14/06/2023 | — | Ambiente desatualizado EFD REINF 2.1.2 | Reinf |
| 12/06/2023 | — | ISS Sorocaba campo 22- País Prestador. (DSERFIS1-33047) | ISS-serviços |
| 05/06/2023 | — | Extração do layout T082AC com acréscimo e dedução da CPRB (DSERTAF2-17691) | retenções |
| 31/05/2023 | — | EFDCON - Valor do ISS não descontando da base de calculo do PIS e COFINS (DSERFIS1-32008) | ISS-serviços |

"Rotina —" significa que o título não cita o fonte.

### 2.3 Pacotes de dicionário relevantes [527848712]

| Pacote | Período | O que mudou | Tema |
|---|---|---|---|
| 018114 | 01/11/2026 a 11/12/2026 | Adequação NT 2026.004 NFCOM (DJOBRIG-3936) | outros |
| 018104 | 01/11/2026 a 11/12/2026 | Adequação estrutural e importação da nova tabela de classificação tributária cclasstrib it 2025.002 v.1.70 (DSERFISE-20492) | reforma |
| 018095 | 01/11/2026 a 11/12/2026 | Nt 2026.008 v1.00 reforma tributária do consumo valor líquido. (DSERFISE-21331) | reforma |
| 018086 | 01/11/2026 a 11/12/2026 | dicionário de dados para aumentar o tamanho do campo F3_PROTOC para 17 posições. (DSERFISE-20213) | outros |
| 017864 | 01/11/2026 a 11/12/2026 | ZFM REFTRIB LEGISLAÇÃO CRIAÇÃO DO CAMPO F2Q NSUFRA NO CADASTRO DE COMPLEMENTOS FISCAIS NT 2025.002 RTC (DSERFISE-19856) | reforma |
| 017743 | 22/08/2026 a 18/09/2026 | CRIAÇÃO DO CAMPO F2Z_ALIQ PARA RELEASE 12.1.2510 EM DIANTE (DJOBRIG-3399) | outros |
| 017721 | 22/08/2026 a 18/09/2026 | CRIAÇÃO DO CAMPO F2Z_ALIQ PARA RELEASE 12.1.2510 EM DIANTE (DJOBRIG-3302) | outros |
| 017513 | até 31/10/2026 | Protheus - NFS-e sem destaque do IRRF no XML único (DSERTSS1-38345) | NFS-e |
| 017493 | 22/08/2026 a 18/09/2026 | Classificação Tributária para atendimento à Reforma Tributária (DSERFIS4-3678) | reforma |
| 017480 | 26/07/2026 a 21/08/2026 | DMS OSASCO SP NOVA OPÇÃO DE GERAÇÃO EM TXT OU CSV NO LAYOUT PARA DEMAIS CONTRIBUINTES (DJOBRIG-117) | ISS-serviços |
| 017430 | 09/05/2026 a 25/07/2026 | ENTEGOV PERCENTUAL DE REDUÇÃO DE ALÍQUOTA E NOVO DADO ADICIONAL (DSERFISE-17684) | reforma |
| 017427 | 26/07/2026 a 21/08/2026 | CFGTRIB - Operando Integração - Integração via ExecAuto (DSERFISE-18140) | outros |
| 017185 | 09/05/2026 a 25/07/2026 | EFDCON - Ajuste de PIS/COFINS e CPRB Facilitador (Opção de excluir) (DJOBRIG-1622) | retenções |
| 017018 | 29/03/2026 a 08/05/2026 | EFDCON - LC 224/2025 e NT 012/2026 Ajuste de PIS/COFINS e CPRB (DJOBRIG-1284) | retenções |
| 016998 | 29/03/2026 a 08/05/2026 | MATA600 Não permite excluir nota de débito (DJOBRIG-1028) | reforma |
| 016644 | 14/02/2026 a 28/03/2026 | Apuração CBS - Dicionário de dados (DSERTAF4-3025) | reforma |
| 016581 | 07/12/2025 a 13/02/2026 | Nova tabela de Faixas Especiais do IRPF 2026 na Tabela Progressiva (DSERFIS4-3167) | retenções |
| 016424 | 08/11/2025 a 06/12/2025 | MATA600 Não permite excluir nota de débito (DSERFIS1-39182) | reforma |
| 016342 | 08/11/2025 a 06/12/2025 | Inclusão dos campos F28_REDALI, CJ3_PREDAL, CJ3_ALIQOR na expedição contínua do backoffice (DSERFISE-13909) | outros |
| 016326 | 08/11/2025 a 06/12/2025 | Protheus - Controle de Liberação das Tags da NT 2025.002 - v 1.30 (DSERTSS1-30020) | reforma |
| 016269 | 08/11/2025 a 06/12/2025 | Adequação do Configurador de Tributos (FISA170) para cadastro do Indicador de Operação (IndOp) (DSERFIS4-2969) | reforma |
| 016239 | 08/11/2025 a 06/12/2025 | Atualização em Produção dos Fontes e Dicionário da Tabela de Crédito Presumido da Reforma Tributária (DSERFIS4-2687) | reforma |
| 016112 | 14/02/2026 a 28/03/2026 | FIS - DTRIPRO_CAPEX-445 - VISÃO REFORMA TRIBUTÁRIA | reforma |
| 014419 | 25/07/2024 a 11/10/2024 | ALTERAÇÃO DA CONSULTA PADRAO DO CAMPO CIX_CODISS NÃO REFLETE NO CONFIGURADOR DE TRIBUTOS (DSERFISE-9767) | ISS-serviços |
| 013747 | 11/05/2024 a 29/05/2024 | Nota conjugada modelo 55 com ISS deve ser considerada na apuração de ICMS (DSERFISE-8479) | ISS-serviços |
| 013288 | 06/01/2024 a 20/01/2024 | MP 1185/2023 - somar o valor do crédito presumido de ICMS (subvenção) a base do PIS/COFINS e do CPRB (DSERFISE-8796) | retenções |

Os pacotes exigem UPDDISTR. Confira o número do pacote na página antes de aplicar.

## 3. Especificações de Requisitos [594429492]

A maioria das páginas está em rascunho e não abre. Ficaram vazias, entre outras: Classificador Fiscal [594431620, 819068740], escopo e documentação do Configurador de Tributos [600802796, 638741945, 819495377, 741848282], Migrador do Configurador [1159635121], Simulador de Cálculo [887750346], APIs do Portal da Reforma e classe ConsumptionTaxData [991865256, 991865680]. **Não há especificação legível de apuração assistida nem de apuração CBS/IBS.** Têm conteúdo as dez abaixo.

### 3.1 Tabela cClassTrib e monofásico [1016677315] — CBS/IBS
Cria o cadastro da classificação IBS/CBS (LC 214/2025, NT 2025.002). Caminho: Atualizações > Facilitadores > Configurador de Tributos > Regras Fiscais > Cadastros > Tabela cClassTrib-IBS/CBS. Aceita inclusão manual ou Outras Ações > Importar Tabela (CSV com `;`, ANSI). Tabela CKB: CKB_CSTCCT, CKB_DTINI/DTFIM, CKB_CST, CKB_CCT, CKB_PREDIB, CKB_PREDCB, e indicadores de redução de base, tributação regular, crédito presumido, monofásico, monofásico retido e destinatário do crédito. O vínculo fica na Regra de Escrituração (CJ2_CSTCCT, CJ2_CCT, CJ2_CCTVIG, CJ2_DESCCT). O cálculo grava CJ3_CST e CJ3_CCT. Releases 12.1.2410 ou anteriores precisam de UPDDISTR com o diferencial SDFBRA.txt.

### 3.2 Classe TaxOperandIntegrator [1003474381] — CBS/IBS
Recebe tributos calculados fora (JSON por item e ID do tributo) e injeta na MATXFIS. A classe não grava; a MATXFIS grava F2D e CJ3. Use entre MafisIniLoad e o fim da MATXFIS. O tributo precisa existir no FISA170 com operando de integração nas regras de base, alíquota e cálculo. Para os tributos novos, o cClassTrib vai dividido: esc_CST (3 primeiros dígitos) e esc_CCT (3 últimos). A partir da 12.1.2510, a Regra de Escrituração aceita Incidência "8 - Integração" e o campo "Incidência da Integração" (1 tributado, 2 isento, 3 outros, 4 a 7 combinações). Se preenchido, ele prevalece sobre o JSON.

### 3.3 Classe TCIProcessing [825302215] — CBS/IBS
Lê em tempo de execução o que o configurador calculou (namespace totvs.protheus.backoffice.fiscal.tciclass). Métodos: GetDataItems, setDataItems (regras de base, alíquota, escrituração, livro), GetHeaderData, GetSpreadSheetData, GetTaxesSubjectToPayment, GetTaxesSubjectToWithholding (exige data de vigência), getAgregTypeByTax, getAdditionalData, GetAllData. Em 14/07/2025 ganhou cClassTrib, CCT e redução de alíquota (F28_REDALI, CJ3_PREDAL, CJ3_ALIQOR). Útil para ponto de entrada de validação.

### 3.4 Classe TCIWritten [827297874] — CBS/IBS
Lê o que já está gravado em F2D e CJ3 pelo ID (D1_IDTRIB/D2_IDTRIB). Retorna base, alíquota, valor, escrituração, cClassTrib, indicador de operação, mensagens e regras. Indexa por regra (F2B_REGRA) ou por ID TOTVS (F2C_CODIGO). Em 02/09/2025 ganhou F2D_BASQTD. Explica MaFisIni (parâmetro 33), ChkTrbGen e MaFisTG para customização aparecer com tributos do configurador. É a base para XML, integração e relatório próprio.

### 3.5 Classe TCAdditionalData [948255132]
Lê os Dados Adicionais do FISA170 (regra de escrituração, perfil de operação, regra de cálculo), em memória (PROCESSING) ou gravados (WRITTEN). Exemplos de chaves: MOTDESICMS, INDNATFRET, REGIMESPEC, INDDOACAO, CCREDPRES, CONDSUSPRE.

### 3.6 Mensageria: mensagens decodificadas [980981136]
Consulta mensagens fiscais geradas pelo configurador. CKA guarda o código e o ID da decodificação (CKA_ID, CKA_IDTRIB, CKA_CODIGO); a CJL identifica a mensagem. Usar MessageGroupDecoder:getDecodedMessages ou getDecodedMessageCode. Serve para levar texto legal ao documento.

### 3.7 Regra de Apuração, FISA315 [836058849]
Trata estorno ou crédito de nota (inclusive BP-e) de período anterior cancelada no atual. Tabelas CJV e CJW: regra, tabela e código de ajuste (CDO/CDY), tributo do configurador ou legado, valor a usar e vigência. MATA953 grava a CDA; SPED Fiscal gera E111/E113. Dicionários citados: 013583 e 013686. Só ICMS.

### 3.8 Mesmo número e série [652601587]
Ativação opcional pelo UpdSerieNF. A série vira identificador de 14 posições (série, mês, ano, espécie) e a série real vai para os campos _SDOC. Desde a 12.1.009 os dois campos são gravados sempre. Impacta customizações, índices, ExecAuto e prefixo financeiro (SerieNfId, NewSerieNfd, RetTypeDoc). Foi feita para comunicação e energia. A página diz não atender SIGATMS. Não ative sem revisar fontes.

### 3.9 LGPD, onda 1 [525796049]
Desde a 12.1.27, acessos 192 (dados pessoais) e 193 (sensíveis) controlam a visualização. O acesso é registrado. Lista os fontes fiscais afetados (FISA170, FISA001, FISA095, MATA910, MATA920, FISR021, FISR080, SPEDFISCAL etc.). Inclua esses acessos na matriz de perfis.

### 3.10 Automação de testes [633325253]
Documento interno da TOTVS sobre cobertura de testes de SPED Fiscal e EFD Contribuições (issues de 2021, casos, suítes, linhas cobertas). Não traz requisito funcional. Sem uso em implantação.


## 4. Checklist: o Fiscal pronto para 2027

Inferido das seções lidas. Não substitui a lista oficial da TOTVS nem foi testado.

**Atualização**
- [ ] Release 12.1.2510 e pacote Backoffice da Expedição Contínua com corte em 07/12/2026 ou posterior [525823851]. Um RPO de nov/2026 não traz as correções publicadas depois.
- [ ] Dicionário: pacotes 018104 (cClassTrib, IT 2025.002 v1.70), 018095 (NT 2026.008, valor líquido), 017864 (F2Q NSUFRA), 017493 (classificação para a reforma), 017430 (ente governamental), 016644 (apuração CBS), 016342 (F28_REDALI, CJ3_PREDAL, CJ3_ALIQOR), 016269 (IndOp), 016239 (crédito presumido), 016326 (tags NT 2025.002), ou o acumulado que os contenha.
- [ ] UPDDISTR concluído e TSS atualizado para as tags novas (conferir com a documentação do TSS).

**Configuração**
- [ ] Tabela cClassTrib (CKB) importada na versão vigente, com datas [1016677315].
- [ ] Regras de Escrituração com CJ2_CSTCCT preenchido e Indicador de Operação (IndOp) onde exigido.
- [ ] Alíquotas e reduções na F28; ente governamental configurado quando houver.
- [ ] Regras de CBS/IBS vigentes em 01/01/2027, sem PIS/COFINS de 2027 em diante.
- [ ] Bases de CSLL e IRRF sem CBS/IBS no modelo híbrido (correções de 17 e 27/11/2026).
- [ ] Base do ISS sem duplicidade de IBS/CBS (correção de 04/12/2026).
- [ ] TES sem livro não grava SFT/SF3 com IBS/CBS (correção de 24/11/2026).
- [ ] Documento de entrada por ExecAuto integra CBS/IBS via JSON (correção de 04/12/2026).
- [ ] Simples Nacional com recolhimento de CBS/IBS por fora, se aplicável (03/12/2026).

**Testes**
- [ ] Saída de serviço: FISSV022 (tributos), FISSV002 (ISS), XML.
- [ ] Devolução, nota complementar, nota de débito e de crédito, entrada com alteração manual de base.
- [ ] Retenções: PCC só até 2026; IRRF, INSS, CSLL e ISS em 2027.
- [ ] ISS: conferir MV_EMIENT antes de fechar o mês.
- [ ] Customizações: revisar as que leem SF4/SF3 e não leem F2D/CJ3 (usar TCIWritten).

**Processo**
- [ ] Trocar MATR914, MATR990 e FISR021 pelo Smart View.
- [ ] Planejar o fechamento de 2026 (EFD Contribuições) e o saldo residual de PIS/COFINS.
- [ ] Pedir à TOTVS a documentação de apuração CBS/IBS e apuração assistida: estas seções não a trazem.

## 5. Armadilhas e cuidados

1. **MV_EMIENT contraditório.** O FISSV002 diz .T. = entrada e .F. = emissão (desde jul/2026) [773514948]. O FISR021 diz .T. = emissão [691464889]. Testar antes de fechar ISS.
2. **Livros de ISS descontinuados** desde 31/10/2024 (MATR914, MATR990, FISR021). Ainda rodam, sem manutenção. O Smart View não é de-para: validar se atende a exigência do município.
3. **FISR080 esconde título parcialmente baixado** de IRRF, INSS e CSLL [552567579]. Não use como base única de conciliação.
4. **Smart View depende de ambiente**: Lib, dicionário e serviço configurados. Sem isso não há substituto para os relatórios antigos.
5. **Listagem de Conferência exige menu manual** em várias rotinas.
6. **cClassTrib em dois campos.** São 3 dígitos de CST e 3 de CCT. O exemplo do TDN escreve "0000001" com 7 dígitos, mas quer dizer 000001 [1003474381].
7. **Importar cClassTrib**: CSV `;` em ANSI. A página repete "Redução do IBS" no campo CKB_PREDCB, que é da CBS [1016677315].
8. **TaxOperandIntegrator** exige todas as propriedades, mesmo zeradas, e o operando nas três regras. Sem isso, para com warning.
9. **Incidência da Integração** na regra prevalece sobre o JSON.
10. **UpdSerieNF** muda o conteúdo de _SERIE. Customização que compara série quebra.
11. **Expedição Contínua não é cumulativa para sempre**: os pacotes somem da página após novo repositório no Portal.
12. **Modelo híbrido (legado + FISA170)** concentrou erros de base (CSLL, IRRF, ISS). Testar cruzado.
13. **Seções vazias**: apuração assistida, NFS-e nacional e APIs da reforma quase não aparecem. Buscar em Faturamento, TSS e Configurador.
14. **PIS/COFINS**: cards, consultas EFD, FISSV012, FISR070, FISR080 e MATA982 ainda os mostram. ⚠️ conferir: PIS/COFINS extintos em 2027.
