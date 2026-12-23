# Fiscal (SIGAFIS) P12: resumo do núcleo

Fonte: `C:\TOTVS\notas-tdn\fiscal-20261223\secoes\` (TDN lido em 23/12/2026). Release de referência: 12.1.2510.
Para Robson e consultores de implantação de Backoffice de serviços. Foco: ISS, retenções (IRRF, INSS, CSLL), Reinf, livros, reforma (CBS/IBS, Configurador FISA170, cClassTrib).

**Regra fixa:** PIS e COFINS deixam de existir em 01/01/2027 (CBS os substitui). Onde o TDN trata de PIS/COFINS, o texto abaixo marca **⚠️ pré-2027**.

**Limite do TDN lido:** o TDN do Fiscal não traz conteúdo de NFS-e, nem da reforma no módulo de Livros Fiscais. Não há páginas sobre CBS/IBS no `fiscal-raiz` (busca por "CBS", "IBS" e "cClassTrib" retorna zero ocorrências no parâmetro). A reforma aparece nas FAQs, na página de ciclo de vida e na API SalesTaxes.

---

## 1. Visão do módulo e fluxo

O módulo Livros Fiscais (SIGAFIS) registra os documentos de entrada e saída, calcula os impostos e gera livros, apurações e arquivos das obrigações. [270093968]

**Fluxo resumido:**

1. **Documento:** entrada (MATA103, MATA910), saída (MATA920), pedido (MATA410/MATA461) e CT-e. A TES (SF4) define o tratamento fiscal de cada linha. [1018568875]
2. **Cálculo:** MATXFIS calcula os impostos nativos (ICMS, IPI, PIS, COFINS, ISS, retenções). Tributos do Configurador (FISA170) entram pelas funções `MaFisRet` e `MaFisIni`. [605867908, 605868324]
3. **Gravação:** cabeçalho em SF1/SF2, itens em SD1/SD2, livro fiscal em SF3 (por documento) e SFT (por item). Guias em SF6. Retenções em SFE. [fiscal-raiz, seção de compartilhamento: 852899309]
4. **Livros e registros:** livros de entrada e saída (P1/P2), Kardex (P3), inventário (P7), apuração IPI/ICMS (P8/P9), ISS por modelo (51, 53, 56, 3), registro de Saídas com ISS, retenções mensais de PIS/COFINS. [fiscal-raiz, seção Relatórios]
5. **Apurações:** ICMS (MATA953), IPI (F8), ISS (tabela mensal ou por documento), PIS/COFINS (FISA001), ressarcimento de ST (FISA302), ajustes de crédito (FISA042). [fiscal-raiz, seção Miscelânea; 1070068057]
6. **Obrigações (arquivos):** SPED Fiscal (EFD ICMS/IPI, rotina SPEDFISCAL), EFD Contribuições (FISA008), DIPJ, DCTF, DIME, GIA, DIPAM, CIAP, Reinf (via TAF, fora deste resumo). [745133327, 663305650, fiscal-raiz]

**Cadastros que alimentam o fluxo:** produtos (SB1), clientes (SA1) e fornecedores (SA2) com município e regime, TES (SF4), TES Inteligente (SFM), naturezas, exceções fiscais, alíquota de ISS por município, código de serviço (campo da SF3 indicado por `MV_CODISS`), CAE e CNAE. [fiscal-raiz, seção Atualizações]

**Regra de tributo no sistema hoje:** o Configurador de Tributos (FISA170) substitui gradualmente a TES no cálculo, na escrituração e na apuração. A TES fica para a integração com estoque, financeiro e ativo. [923184811, 1076455560]

---

## 2. Ciclo de vida: descontinuações e substitutos

| Item | O que o TDN diz | Substituto / ação | Pageid |
|---|---|---|---|
| Rotinas descontinuadas em 2024 (Livros Fiscais) | Página sem versão publicada (rascunho). Lista não disponível. | Confirmar a lista com a TOTVS antes de afirmar qualquer rotina como descontinuada. | [841682166] |
| Relatórios Fiscal de 31/10/2024 | Página sem versão publicada. | Não citar como descontinuada sem confirmação. | [841682839] |
| Rotinas descontinuadas em 12/2026 | Página sem versão publicada. Lista não disponível. | Idem. | [1063922688] |
| Extrator TAF (31/12/2026) | Página sem versão publicada. | Ver o estudo `taf-como-funciona.md`. | [1063922799] |
| TES (regras fiscais) | Convivência TES + rotinas legadas prevista até a 12.1.2710. Novas evoluções tributárias só no Configurador. | Migrar regras de tributo para o Configurador (FISA170). | [1076455560, 923184811] |
| Retenções na Natureza Financeira | O Configurador recebe as retenções que hoje ficam na natureza. | Cadastrar as retenções no Configurador. | [923184811] |
| UF x UF, Exceção Fiscal, parâmetros MV_ e campos fiscais em cadastros | O Configurador substitui os cadastros de cálculo, escrituração e apuração. | Mapear cada campo customizado antes da migração. | [923184811] |
| Composição de ICMS com IBS/CBS | Cenário com ICMS composto por IBS/CBS deve ser calculado todo no Configurador. Não haverá manutenção da arquitetura híbrida (TES + Configurador) para isso. | Processo tributário inteiro no Configurador. | [1076455560, 923184811] |
| TES Inteligente | Mantém a integração com outros módulos. Aplicação menor, com menos TES. | Uso opcional, para integração. | [923184811] |
| IBS/CBS na base do ICMS | Sem norma nacional vigente. Interpretação de fiscos estaduais com base na LC 87/96, art. 13. | Acompanhar a orientação da Consultoria de Segmentos. Não tratar como regra fechada. | [1076455560] |

**⚠️ pré-2027:** a convivência da TES vai até a 12.1.2710 por causa da extinção de PIS/COFINS em janeiro de 2027. [1076455560, 923184811]

---

## 3. Parâmetros MV_

O `fiscal-raiz` tem **1.174 blocos de parâmetro**, com **1.164 nomes distintos** (10 repetidos). Muitos blocos trazem apenas a descrição; o campo "Conteúdo" fica vazio. Padrão "vazio" abaixo significa que o TDN não informa o valor padrão.

### 3.1 Tabela: alta e média relevância

| Parâmetro | Para que serve | Padrão | Relevância para serviços | ⚠️ pré-2027? |
|---|---|---|---|---|
| MV_ESTADO | UF da empresa, base do cálculo de ICMS | SP (exemplo do TDN) | Alta | não |
| MV_CIDADE | Nome do município da empresa, igual ao cadastro de cliente | vazio | Alta | não |
| MV_CODREG | Regime tributário do emitente na NF-e (1 Simples, 2 Simples com excesso, 3 regime normal) | vazio | Alta | não |
| MV_OPTSIMP | Indica se o contribuinte é optante do Simples (tag OptanteSimplesNacional) | 1 = Sim, 2 = Não | Alta | não |
| MV_SIMPLES | Filial do declarante enquadrada no Simples (S/N) | vazio | Média | não |
| MV_ALIQSIM | Alíquota de ICMS do Simples no período | vazio | Média | não |
| MV_DATAFIS | Data limite para operações fiscais (bloqueia período fechado) | 01/01/80 | Alta | não |
| MV_ALIQISS | Alíquota padrão de ISS para serviços (percentual do município) | 5 | Alta | não |
| MV_TXISS | Alíquota padrão de ISS no cálculo do sistema | 5 | Alta | não |
| MV_CODISS | Campo da SF3 com o código do serviço no documento | vazio | Alta | não |
| MV_INCISS | Verifica se o cálculo de ISS deve ser embutido no preço | vazio | Alta | não |
| MV_ISSRETD | Retém ISS quando há cálculo no documento e a natureza não calcula ISS | vazio | Alta | não |
| MV_ISSXMUN | Tratamento de ISS por município (liga/desliga) | .T. | Alta | não |
| MV_ISSST | Recolhimento de ISS pelo livro fiscal (.T.) ou pelo cadastro de cliente/fornecedor (.F.) | vazio | Alta | não |
| MV_TPNFISS | Tipos de documento que calculam ISS só pela natureza (E = entrada, S = saída) | vazio | Alta | não |
| MV_DESCISS | Se o cliente recolhe o ISS, desconta do título; define se o ISS é calculado e destacado | vazio | Alta | não |
| MV_TPABISS | Abatimento do ISS quando o cliente é responsável (1 = desconto, 2 = título de abatimento) | vazio | Alta | não |
| MV_MRETISS | Momento da retenção de ISS em aquisições (1 = emissão do título principal, 2 = baixa) | vazio | Alta | não |
| MV_DEDISS | Momento da dedução do ISS (1 = baixa, 2 = emissão do título) | vazio | Alta | não |
| MV_FMINISS | Retenção de ISS só se a base atingir o valor mínimo | vazio | Alta | não |
| MV_VRETISS | Valor mínimo para dispensar a retenção de ISS | vazio | Alta | não |
| MV_NFESERV | Composição da descrição do serviço na NF-e/NFS-e (1 = pedido ou SX5; 2 = só SX5) | vazio (ver TDN) | Alta | não |
| MV_ENDSERV | Endereço do local da prestação do serviço (array: endereço, número, complemento, bairro, cidade, UF, CEP) | {} | Alta | não |
| MV_CDCRICL, MV_CDCRIFO, MV_CDSCHPR, MV_CDSCHTO | Campos de SF2 e SF1 com o código do município do local da prestação (pares de cliente/fornecedor, saída/entrada) | vazio | Alta | não |
| MV_ISS_IRF, MV_ISS_CSL | Dedução de IRRF e CSLL da base do ISS (LC 118) | vazio | Alta | não |
| MV_ISS_PIS, MV_ISS_COF | Dedução de PIS e COFINS da base do ISS (LC 118) | vazio | Alta | **⚠️ sim** |
| MV_ISSVENC | Dias para recolher o ISS e período de apuração | 10,1 | Média | não |
| MV_DIAISS | Data de vencimento dos títulos de ISS | vazio | Média | não |
| MV_RNDISS | Arredondamento do ISS na NFS-e de São Paulo (T = arredonda, F = trunca) | T ou F (sem padrão no TDN) | Média | não |
| MV_TRNDISS | Arredondamento do ISS por documento (1) ou por item (2), NFS-e de SP | 1 | Média | não |
| MV_VBASISS | Limite de base para retenção de ISS (caso de São Bernardo do Campo/SP) | 5620.50 (exemplo do TDN) | Média | não |
| MV_CODMUN | Campo da SA1 com o código do município do cliente (meios magnéticos) | vazio | Média | não |
| MV_CODMUNF | Campo da SA2 com o código da cidade do prestador de serviço (Goiânia) | vazio | Média | não |
| MV_GISSISS | Campo 8 do layout de Serviços Prestados PJ: código de ISS ou CNAE | vazio | Média | não |
| MV_DESCSRV | Descrição do serviço na impressão do RPS (.F. = tabela 60, .T. = campo informado) | .F. | Média | não |
| MV_ISSAJU | Municípios do quadro de ajustes do ISS retido na fonte | vazio | Média | não |
| MV_CSLL | Natureza dos títulos de CSLL | "CSLL" | Alta | não |
| MV_INSS | Natureza dos títulos de INSS | "INSS" | Alta | não |
| MV_IRF2 | Impostos manuais de IRRF (grupo 02, DCTF): naturezas | vazio | Alta | não |
| MV_CSLL2 | Impostos manuais de CSLL (grupo 05, DCTF): naturezas | vazio | Média | não |
| MV_IRPJ | Impostos manuais de IRPJ (grupo 01, DCTF): naturezas | vazio | Média | não |
| MV_CSS | Natureza da Contribuição para a Seguridade Social | "CSS" | Média | não |
| MV_IMPCSS | Imprime a CSS no campo Observação do livro fiscal | vazio (default: imprime) | Média | não |
| MV_CSLDIPJ, MV_IRDIPJ, MV_CSLLEP, MV_IREP | Código de retenção (CSLL, IRPJ, empresa pública) para o registro R57 da DIPJ | vazio | Média | não |
| MV_CTRAUTO | NF de complemento de frete: base de IRRF e INSS pela natureza (T) ou produto (F) | F | Média | não |
| MV_TXCSLL | Alíquota padrão de CSLL | 1 | Alta | não |
| MV_BR10925 | Momento da retenção de PIS, COFINS e CSLL (1 = baixa, 2 = emissão) | 2 | Alta | **⚠️ sim** (PIS/COFINS) |
| MV_TXPIS | Alíquota padrão de PIS | 0,65 | Média | **⚠️ sim** |
| MV_TXCOF | Alíquota padrão de COFINS | 3 | Média | **⚠️ sim** |
| MV_MINPIS, MV_MINCOF | Valor mínimo de retenção de PIS e COFINS (Lei 9.430, art. 68) | vazio (ex.: 10) | Média | **⚠️ sim** |
| MV_PISVENC, MV_COFVENC | Dias para recolher PIS e COFINS e período de apuração | 15,1 | Média | **⚠️ sim** |
| MV_APURPIS, MV_APURCOF | Alíquota de apuração de PIS e COFINS: padrão ou MV_TXPIS / MV_TXCOFIN | .F. | Média | **⚠️ sim** |
| MV_PISNAT, MV_COFINS, MV_CSLL (naturezas), MV_PISAPC, MV_COFAPC, MV_PISAPNC, MV_COFAPNC, MV_PISAPUR, MV_COFAPUR | Naturezas dos títulos de PIS e COFINS (cumulativo, não cumulativo e apuração) | "PIS", "COFINS" | Média | **⚠️ sim** |
| MV_M996RET, MV_M996TPR, MV_A1M996 | Retenção diferenciada de PIS/COFINS para pessoa jurídica de direito público (Lei 9.718, art. 7) | vazio | Alta (serviço a órgão público) | **⚠️ sim** |
| MV_DBSTPIS, MV_DBSTCOF | Retira o ICMS solidário da base de PIS e COFINS | vazio | Média | **⚠️ sim** |
| MV_RNDPIS | Arredondamento do PIS de retenção (T = arredonda, F = trunca) | .F. | Média | **⚠️ sim** |
| MV_TPALPIS, MV_TPALCOF | Origem da alíquota de PIS/COFINS (1 = naturezas; 2 = produtos, naturezas ou MV_TXPIS) | vazio | Média | **⚠️ sim** |
| MV_CPPCAGR, MV_ACPPCAG | Crédito presumido de PIS e COFINS (Lei 12.058/2009) e alíquotas | .F.; {0.8250,3.8} | Média | **⚠️ sim** |
| MV_CODTPCC, MV_CODTPCR | Tipos de crédito para compensação e ressarcimento no SPED PIS/COFINS | vazio | Média | **⚠️ sim** |
| MV_CFOFAT | CFOPs de faturamento (receita) | 511/611/711/512/612/712/... | Média | não |
| MV_CHVNFE | Consulta a chave de NF-e/CT-e no portal da SEFAZ | vazio | Média | não |
| MV_DCHVNFE | Obriga a digitar a chave de NF-e/CT-e quando a espécie é SPED/CTE | vazio | Média | não |
| MV_RASTRO | Controle de rastreabilidade (lote) no estoque | S | Média | não |
| MV_ESTICM | Alíquota interna de ICMS de cada UF (base de ST e DIFAL) | UF + alíquota (ex.: SP18) | Média | não |
| MV_ICMPAD | Alíquota interna padrão de ICMS dentro do estado | 18 | Média | não |
| MV_ALIQICM | Alíquotas de ICMS disponíveis (formato 0/7/12/18/25/37) | 0/7/12/18/25/37 | Média | não |
| MV_ICMSVENC | Dias para recolher ICMS e período de apuração | 03,1 | Média | não |
| MV_ICMSNFC | Calcula ICMS na NF complementar (T = sim) | vazio | Média | não |
| MV_DCOMPRO | Deduz o ICMS complementar do ICMS próprio na GNRE via apuração | vazio | Média | não |
| MV_GIAEFD | Valores declaratórios (CDV) calculados pela apuração de ICMS | .F. | Média | não |
| MV_LC102 | Meses para apropriação do CIAP quando há fatores de conversão | 48 | Média | não |
| MV_REGSPED | Títulos que não devem gerar registros no SPED Fiscal (ex.: C110) | vazio | Média | não |
| MV_APUSEP | Livros de apurações separadas para gerar os registros 1900 do SPED | vazio | Média | não |
| MV_CHARSER | Caracteres especiais permitidos na série do documento | vazio | Média | não |
| MV_TPSERIE | Configuração de séries (separadores "-" e "/") | vazio | Média | não |
| MV_CAMPCLI, MV_CAMPFOR | Código SIAFI do local da prestação (SF2 e SF1), para administração pública | vazio | Média | não |

**Observação:** o TDN não traz nenhum MV_ específico de CBS ou IBS. A reforma fica no Configurador (FISA170), não em parâmetro. [fiscal-raiz]

### 3.2 Contagem dos parâmetros de baixa relevância (aproximada, por nome)

A contagem abaixo vem de palavras no nome do parâmetro. Ela é indicativa, não item a item. Um mesmo parâmetro pode cair em mais de um tema.

| Tema | Aprox. de parâmetros | Exemplos de prefixo |
|---|---|---|
| ICMS, ST, DIFAL, FCP, GNRE, CIAP | ~60 | MV_ICMS*, MV_ST*, MV_DIF*, MV_GNR*, MV_CIAP* |
| IPI | ~15 | MV_IPI*, MV_MINIPI, MV_RSATIVO |
| SPED, EFD, livros, apuração | ~95 | MV_SPED*, MV_EFD*, MV_LIV*, MV_APUR* |
| Documentos, séries, numeração | ~70 | MV_NFE*, MV_SERIE*, MV_NUM*, MV_DOC* |
| Regionais de um só estado (DIEF-PA, DAC-AL, DCR-E, GIA-SC, Sintegra, termos de ISS de cidade X) | ~340 (muito sobreposto com os outros temas) | MV_DIEF*, MV_DAC*, MV_DCRE*, MV_GIA*, MV_MTR*, MV_LISS*, MV_ABR*, MV_ENC* |
| Outros tributos e naturezas (IOF, FUST, FUNTTEL, CSS, IRPJ, retenções de terceiros) | ~65 | MV_FUST, MV_FUNTTEL, MV_IOF, MV_NAT* |
| Sem tema claro pelo nome | ~400 | Revisar quando houver caso de uso |

Em resumo: a maioria dos parâmetros é regional (um estado ou um município). Para serviços, o núcleo é ISS, retenções, PIS/COFINS (⚠️ pré-2027), data fiscal e dados de município.

---

## 4. Integrações e funções

### 4.1 Integrações

| Item | O que é | Quando usar | Pageid |
|---|---|---|---|
| **API SalesTaxes** (`/salesTaxes`, SIGAFAT, FAT0308) | Simula e consulta valores e tributos de um pedido de venda. O SIGAFIS monta o retorno fiscal em JSON: cabeçalho, `TaxesDetail` (resumo por tributo) e detalhe por item (`tributos_genericos`, com CBS, IBS e outros do Configurador). | Integrador que precisa conferir carga tributária antes de faturar. | [1156011743] |
| **TaxOpJson** (classe `TaxOperandIntegrator`) | Recebe tributos já calculados por outro sistema, com operando de integração no Configurador. Usa ExecAuto (exemplo do TDN: MATA910; MATA920 é citada como rotina relacionada). Retorna .T. ou .F., e o detalhe vai para o log (WARN/INFO). | Quando a nota vem calculada de fora e o Protheus só grava. Tributo precisa ter operando de integração cadastrado. | [1008231251] |
| **INTFAC** (facilitador MATA984) | Altera em lote campos de cadastro (SA1, SA2, SB1, SF4, SFM, SE1, SE2). Cinco passos: campos, filtro, grupo, edição, resumo. | Manutenção em massa de cadastro. Sempre escolher a filial certa antes do filtro. | [600144076] |

**Cuidados:**
- A API SalesTaxes só retorna `tributos_genericos` com o fonte `backoffice.fiscal.materials.taxresponse.builder.tlpp` no RPO. O TDN prevê essa atualização para a expedição contínua de dezembro de 2026. Conferir o RPO antes de prometer o detalhe ao integrador.
- O exemplo de TaxOpJson usa variáveis não declaradas (`jTributo`, `jIdTrib`). Adaptar antes de copiar. O texto também cita expedição de dezembro de 2025 em um documento lido em 2026. Confirmar o pacote na TOTVS.

### 4.2 Funções MaFis e MaAval

| Função | O que faz | Quando usar | Pageid |
|---|---|---|---|
| **MaFisIni** | Inicia a MATXFIS. Monta o cabeçalho do documento (aNFCab) com cliente, tipo de NF, tratamento de ISS (`cRecolheISS`), cálculo de PIS/COFINS/CSLL (`lCalcPCC`), INSS (`lCalcINSS`) e tributos genéricos (`lCalcTG`). | Obrigatória antes de carregar qualquer item. | [605868324] |
| **MaFisIniLoad** | Adiciona um item ao aNFItem sem recalcular a cada item. | Preferir a `MaFisAdd` em carga de muitos itens. Pode estornar totais (`lEstorno`). | [605010569] |
| **MaFisRef** | Localiza a referência fiscal (`NF_` ou `IT_`) e atualiza o valor. | Usar no X3_VALID de campos de cabeçalho e item. | [723310767] |
| **MaFisRet** | Retorna valores calculados. Para tributos do Configurador: `NF_TRIBGEN` e `IT_TRIBGEN`, com sigla e referência (base, alíquota ou valor). | Ler CBS, IBS e outros tributos genéricos calculados pelo FISA170 no ponto de cálculo. | [605867908] |
| **MaAvalTes** | Verifica se a TES serve para a operação (E = entrada, S = saída). Retorna .F. e exibe HELP se não servir. | Validar TES em rotina própria ou em integração. | [723311192] |
| **SIRETPER** | Gera arquivos de retenções e percepções de Ingresos Brutos de Tucumán (Argentina). | Não se aplica ao Brasil. | [1054134336] |

---

## 5. Smart View do Fiscal: objetos e pré-requisitos

**Todos os objetos do TDN são da América Latina (Argentina, Colômbia, México e Paraguai).** Nenhum é de serviço no Brasil.

**Pré-requisitos comuns:**
- Configuração do Smart View no ambiente (documento próprio da TOTVS).
- Amarração Protheus x Smart View pela função `APCFG770`. Disponível no menu do Configurador a partir de 12.1.2510. Em 12.1.2410, incluir o menu manualmente.
- Grupo de perguntas próprio (ex.: `FISSV098`, `FISSV503`). Em 12.1.2410, criar o menu e o grupo de perguntas à mão.

| Objeto | País | Função / release | Tabelas | Pageid |
|---|---|---|---|---|
| Agentes fiscais x Impostos (`backoffice.sv.fis.taxagent`), base MATR098 | ARG | FISSV098; 12.1.2510 | SFZ, SFB (perguntas) | [1022391493] |
| Arquivos distritais (`backoffice.sv.fis.districtfiles`) | COL | FISSV503; 12.1.2610 | SF1, SD1, SF2, SD2, SFB | [1036752243] |
| Auxiliar de impostos (`backoffice.sv.fis.taxAnalysis`), base MATR996 | COL | FISSV996; 12.1.2610 | SIGAFIS, SFB, SA1, SA2 | [1023292552] |
| DIOT (`backoffice.sv.fis.diot`) | MEX | FISSV188; 12.1.2510 | SA2 e demais | [1023292617] |
| Empresas por zona fiscal (`backoffice.sv.fis.taxzone`), base MATR099 | ARG | FISSV099; 12.1.2510 | SFH (receitas brutas) | [1023292647] |
| Lucros fundo cooperativo (`backoffice.sv.fis.additionaltaxsettings`), base MATR994 | ARG | FISSV994; 12.1.2510 | SFF | [1023292691] |
| Libro fiscal de compra y venta (`FinancialSettlements_par`), FISR502 | PAR | FISSV501; até 12.1.2410 | SA1, SA2, SF1, SF2, SF3 | [789996667] |
| Libro fiscal de ventas (`PurchasesSales`), MATRAR2B | ARG | FISSV500; até 12.1.2410 | SA1, SA2, SF1, SF2, SF3 | [793804915] |

**Atenção:** o TDN diz 12.1.2610 para a Colômbia e 12.1.2510 para os demais. Conferir a versão antes de prometer a rotina.

---

## 6. FAQ: classificação e as 15 mais úteis

### 6.1 Classificação por tema (36 FAQs no TDN)

| Tema | Páginas (pageid) |
|---|---|
| Reforma tributária e TES x Configurador | [1018568875] híbrida, [923184811] descontinuação da TES, [1139409284] compras governamentais, [1070068057] LC 224/25, [1120113066] atualização EFD 2026/2027, [1149191554] CT-e (FISA170) |
| Retenções e 1601 (pagamentos eletrônicos, FISA312) | [770963231], [758487276], [758488305], [758487749], [778796172] |
| SPED Fiscal (EFD ICMS/IPI) | [745133327] scheduler, [745747853] bloco H, [747329175] C197, [781215788] C100, [758487276], [736167590] EFD Contribuições F525 |
| EFD Contribuições (PIS/COFINS) ⚠️ pré-2027 | [715149464] M220, [663307806] bloco I, [761005660] data C100/C170, [736167590] F525 |
| ICMS, DIFAL, ST | [733199209] GNRE DIFAL, [732662573] gera guia complementar, [721006849] D1_ALIQSOL, [718970120] cBenef/E115 |
| Documentos e cadastros | [789412442] série e numeração, [706135215] inscrição estadual, [852899309] compartilhamento, [1135470295] rastro ativo IPI |
| Regionais (um estado) | [699177071] DIME SC (MEI) |
| Ambiente e RPO | [684017023] MATRAPR no RPO padrão |

### 6.2 As 15 mais úteis para serviços e reforma

| # | Sintoma | Causa | Solução | Pageid |
|---|---|---|---|---|
| 1 | Imposto somado duas vezes no total da nota | TES agrega o imposto ao total e o Configurador soma o mesmo tributo | Escolher uma fonte única de regra. Tirar da TES o que já está no Configurador. | [1018568875] |
| 2 | Depois da migração, as regras fiscais não aparecem | TES não migra sozinha para o Configurador | Parametrizar as regras no FISA170. Campos de integração (estoque, financeiro, ativo) ficam na TES. | [923184811] |
| 3 | Retenção deixou de calcular | Retenções saem da natureza financeira e passam ao Configurador | Cadastrar as retenções no Configurador antes de virar a chave. | [923184811] |
| 4 | Nota de compra governamental sem redução | Falta redução 100% na regra de alíquota, cClassTrib 200010 não vinculado, ente governamental não classificado | Checklist: regras ALIQ01 a ALIQ03 com redução de 100%; cClassTrib 200010 na escrituração; campo Ente Governo no cliente; Oper.Governo no pedido; conferir `gTribCompraGov` no XML. | [1139409284] |
| 5 | 5 | Ajuste de PIS/COFINS não gerado (2026) ⚠️ pré-2027 | FISA042 só gera ajuste automático se o documento foi calculado pelo Configurador | Lançar o ajuste manualmente na FISA042, ou informar AJUPISCOF em "Regra de Escrituração do Tributo" nos dados adicionais. | [1070068057] |
| 6 | Escrituração de C100 sem os tributos da reforma (2026) | Pacote 2026 ainda não aplicado no ambiente | Abrir ticket e pedir a issue DJOBRIG-1442 (pacote previsto até 30/09). O layout 2027 (DJOBRIG-2942) sai em pacote separado. | [1120113066] |
| 7 | Registro 1601 aparece de todas as filiais | Tabelas CRJ e CRQ não estão com o mesmo compartilhamento de SF3 e SFT | Alinhar o compartilhamento de CRJ e CRQ ao de SF3 e SFT. | [770963231] |
| 8 | Participante aparece com valor somado (banco + fornecedor) | Banco vinculado a fornecedor: os valores somam no mesmo participante | Esperado. Conferir o valor no 1601 antes de declarar. | [758488305] |
| 9 | Título compensado não aparece no 1601 | O valor vai no fato gerador (recebimento do adiantamento), não na compensação | Comportamento correto. Não corrigir. | [778796172] |
| 10 | 1601 sem movimento do SIGALOJA | Não há lançamento de loja | Lançar na FISA312 ou usar "Outras Ações" para importar as baixas do financeiro. | [758487276] |
| 11 | SPED agendado sai diferente do manual | Parâmetro novo no wizard não foi passado ao programa agendado | Ao mudar o wizard, incluir o parâmetro também no programa do scheduler (PARAMIXB). | [745133327] |
| 12 | Alerta ao reiniciar numeração da nota | Chave da nota inclui a série; número repetido com a mesma série e loja | Usar espaços no início da série e, depois, pontos. Evitar aspas, asterisco, % e $. | [789412442] |
| 13 | Diferença de centavos entre FT_CRDTRAN e FT_CRPRST no CT-e | Natureza jurídica distinta dos dois créditos presumidos, sobre bases arredondadas de forma diferente | Não é erro. Se precisar de uma fórmula exata, definir no FISA170. | [1149191554] |
| 14 | Inscrição estadual recusada no cadastro de cliente ou fornecedor | Cada UF tem quantidade de caracteres própria (ex.: MG = 13) | Informar a IE com a quantidade exigida pela UF. O TDN diz que não haverá mudança no Protheus sem mudança na legislação dos arquivos magnéticos. | [706135215] |
| 15 | ST ou DIFAL aparecem no D1_ALIQSOL sem valor gravado | MV_ESTICM serve só de base de cálculo; o valor exige margem de ST ou operação interestadual | Conferir MV_ESTICM e a margem no produto. Para operação interna sem ST, o campo fica sem valor. | [721006849] |

---

## 7. Armadilhas e cuidados

1. **TES e Configurador do mesmo tributo:** não manter a mesma regra nos dois. Gera duplicidade de cálculo. [1018568875]
2. **Retenção no Configurador x natureza:** após migrar, a natureza deixa de reter. Conferir o cálculo antes do fechamento. [923184811]
3. **Compartilhamento de tabelas:** não alterar sem analisar. A TOTVS não recomenda mudança em CD2, CDA, SC5, SC6, SC7, SD1, SD2, SE5, SF1, SF2, SF3, SF6 e SFT. [852899309]
4. **Data fiscal:** o sistema usa a data de entrada (FT_ENTRADA) para apuração e arquivos. `MV_DATAFIS` bloqueia o período fechado. [761005660]
5. **Série:** caracteres especiais e espaços afetam a chave. Os arquivos magnéticos retiram esses caracteres. [789412442]
6. **SPED agendado:** o wizard vai em array por posição. Trocar a ordem ou esquecer um parâmetro muda o arquivo. [745133327]
7. **API SalesTaxes:** o detalhe de tributos genéricos depende de um fonte que ainda não foi liberado. Não prometer o detalhe antes de conferir o RPO. [1156011743]
8. **TaxOpJson:** o exemplo do TDN tem variáveis não declaradas. Testar em ambiente local antes de usar. [1008231251]
9. **Ajustes de PIS/COFINS ⚠️ pré-2027:** documento sem cálculo pelo Configurador fica fora da geração automática. O ajuste vira lançamento manual. [1070068057]
10. **Descontinuações:** as páginas de rotinas descontinuadas (2024 e 12/2026) estão sem conteúdo publicado. Não afirmar que uma rotina foi descontinuada sem confirmação. [841682166, 1063922688]
11. **Conteúdo fora do Brasil:** o `fiscal-raiz` tem tabela de parâmetro e menu de módulo, mas as seções de Smart View e funções incluem Argentina, Colômbia, México e Paraguai. Não aplicar esses objetos ao Brasil.
12. **Etiqueta "Segmento: Serviços":** o TDN usa essa etiqueta em páginas de tudo. Ela não indica conteúdo de serviço no Brasil.
13. **Parâmetro sem valor no TDN:** cerca de 400 parâmetros não têm descrição clara. Não supor padrão. Conferir no SX6990 do ambiente local.
14. **Bloco H (motivo 06):** a opção "2-Sim" do SPED inclui produto sem movimento. A GIA-RS valida os campos 53 e 54 contra o bloco H. [745747853]
15. **MATRAPR no RPO padrão:** o alerta de compilação pode aparecer com AppServer antigo. Ver o caminho de RPO custom. [684017023]

---

## 8. Páginas lidas

**Raiz e seções principais**
- [270093968] Fiscal - Protheus 12 (raiz, com Objetivo, Parâmetros, Atualizações, Consultas, Relatórios, Miscelânea)
- [514454190] Conceitos - Fiscal - P12 (sem conteúdo no arquivo)
- [841682134] Ciclo de Vida (SIGAFIS), com:
  - [841682166] Livros Fiscais - Rotinas descontinuadas em 2024 (sem conteúdo)
  - [841682839] 31/10/2024 Relatórios Fiscal (sem conteúdo)
  - [1063922688] Rotinas descontinuadas em 12/2026 (sem conteúdo)
  - [1063922799] 31/12/2026 Extrator TAF (sem conteúdo)
  - [1076455560] TES - Cenários de composição do ICMS com IBS e CBS

**Funções**
- [539527253] Funções - Fiscal - P12
- [1054134336] Aplicativo SIRETPER (Argentina)
- [723311192] MaAvalTes
- [605868324] MaFisIni
- [605010569] MaFisIniLoad
- [723310767] MaFisRef
- [605867908] MaFisRet

**Integrações**
- [514719960] Integrações - Fiscal - P12 (sem conteúdo publicado)
- [1156011743] API SalesTaxes (CFGTRIB)
- [600144076] INTFAC (MATA984)
- [1008231251] TaxOpJson

**Smart View**
- [759937508] SmartView - Fiscal
- [789996435] Fiscal - Localizaciones
- [1022391493] ARG agente fiscal por imposto
- [1036752243] COL archivos distritales
- [1023292552] COL auxiliar de impostos
- [1023292617] MEX DIOT
- [1023292647] ARG empresas por zona fiscal
- [789996667] PAR libro fiscal de compra y venta
- [793804915] ARG libros fiscales de venta
- [1023292691] ARG lucros fundo cooperativo

**FAQ (36 páginas)**
- [663304266] FAQ - Fiscal - P12 (índice, sem conteúdo)
- [727353490] Apurações (sem conteúdo)
- [695203181] Arquivos magnéticos (sem conteúdo)
- [1018568875] Boas práticas na utilização híbrida (Configurador e TES)
- [923184811] Descontinuação das operações fiscais da TES
- [718970048] Documentos fiscais (sem conteúdo)
- [663305650] EFD Contribuições (sem conteúdo)
- [684013057] Relatórios Fiscal - P12 (sem conteúdo)
- [732662573] Gera Guia ICMS Compl. na apuração
- [699177071] DIME SC, registro 50 (MEI)
- [736167590] EFDCON, campo 10 do F525
- [747329175] SPEDFISCAL, dois C197 com o mesmo código
- [745747853] SPEDFISCAL, bloco H com motivo 06
- [1120113066] SPEDFISCAL, atualizações 2026 e 2027
- [745133327] SPEDFISCAL, scheduler
- [770963231] Registro 1601, todas as filiais
- [758487276] Registro 1601 sem SIGALOJA ou ponto de entrada
- [758488305] Registro 1601 com banco
- [758487749] Registro 1601 com FISA312 e PE SPED1601
- [778796172] Registro 1601, títulos compensados
- [781215788] SPEDFISCAL, C100, situação do documento
- [695203229] SPDFIS, manual de utilização (sem conteúdo)
- [733199209] GNRE DIFAL F2_GNRDIF
- [789412442] Número, série, fornecedor e loja repetidos
- [718970120] CBenef com a tabela 5.2
- [1149191554] CT-e, diferença de centavos FT_CRDTRAN x FT_CRPRST
- [1139409284] Nota para compras governamentais (cClassTrib 200010)
- [721006849] D1_ALIQSOL na entrada
- [852899309] Compartilhamento das tabelas fiscais
- [1135470295] Rastro ativo (B1_RSATIVO)
- [663307806] Bloco I com PLS (EFD Contribuições)
- [715149464] Registro M220 (ajuste PIS/COFINS) ⚠️ pré-2027
- [1070068057] LC 224/25, documentos sem Configurador (FISA042)
- [761005660] Data correta de C100 e C170
- [684017023] MATRAPR no RPO padrão

**Integrações e outros**
- [628627108] TOTVS News Fiscal (sem conteúdo)
- [628632309] News: exclusão do ICMS da base de PIS/COFINS (2021) ⚠️ pré-2027
- [706135215] News: inscrição estadual no cadastro

**Páginas de conteúdo ausente no arquivo:** `conceitos-fiscal.md`, `ciclo-de-vida-sigafis.md` (parcial), `integracoes-fiscal.md` (página principal), e as páginas de rascunho listadas acima.
