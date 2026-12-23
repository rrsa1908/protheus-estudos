# TDN Fiscal P12: Menu do Módulo > Miscelânea

Estudo para implantação em empresa de serviços (12.1.2510). Fonte: TDN, lido em 23/12/2026. O número entre colchetes é o pageId.

Como li: 191 páginas no recorte. Li a fundo ISS, Bloco B, TIT e os pontos de serviço. Li as páginas municipais em formato condensado (abertura, parâmetros e passos). Nas páginas de ICMS/IPI só cataloguei. Códigos e nomes de arquivo vêm do TDN. Confira menu e dicionário na base antes de prometer algo ao cliente.

Marca: ⚠️ pré-2027 = PIS/COFINS. Vale só para fatos geradores até 31/12/2026.

## 0. Visão rápida

- Quase toda declaração municipal de ISS sai da rotina **Instruções Normativas (MATA950)** com um arquivo `.INI` (ou `.XML`) copiado para `\SYSTEM`.
- Alguns municípios têm rotina própria (FISA205, FISA215, FISA305, FISA306, FISA307, FISA311).
- Apuração de ISS: **MATA954**. O Bloco B (só DF) usa **FISA300**.
- O recorte não tem página de EFD-Reinf, DIRF como obrigação, NFS-e padrão nacional nem apuração assistida de CBS/IBS.
- A reforma aparece no TIT (simulador), no SPED Fiscal (leiaute 021) e no Configurador de Tributos.

## 1. Catálogo

### 1.1 Apurações e acertos

| Grupo | Obrigação/rotina (código) | Esfera | Para que serve | Relevância para serviços | pageId |
|---|---|---|---|---|---|
| Apuração | APUISS (MATA954) | Municipal | Apura ISS por município, gera título e guia | **Alta** | 654295834 |
| Apuração | Apuração de ISS Bloco B (FISA300) | Municipal (DF) | ISS próprio, substituto e uniprofissional para a EFD | Alta no DF | 500292737 |
| Apuração | APURSN, Novo Simples Nacional (FISA153) | Federal | Estima o PGDAS (LC 155/2016) | Alta se optante | 642621812 |
| Apuração | Relatórios de regime de caixa do Simples (FISR153C e "em aberto") | Federal | Conferem a base por recebimento | Média | 720342629, 485855918 |
| Apuração | EFD Contribuições (FISA001, FISA008) ⚠️ pré-2027 | Federal | Apura PIS, COFINS, CPRB e gera o arquivo | **Alta até 2026** | 212896468, 715144991 |
| Apuração | APUICM (MATA953) | Estadual | Apura ICMS | Só transporte e comunicação | 270894388 |
| Apuração | Sub-apuração de ICMS | Estadual | Registro 1900 do SPED | Baixa | 484694802 |
| Apuração | APUIPI | Federal | Apura IPI | Nenhuma | 270093976 |
| Apuração | Ressarcimento ICMS-ST (geral, MG, RS, SC, SP) | Estadual | Ressarcimento e complemento de ST | Nenhuma | 525806853, 698288943, 698294461, 484701377, 698292557 |
| Apuração | AMCREDEST, APUFOM, documentos cancelados BP-e/CT-e | Estadual | Incentivos e regra de cancelados | Nenhuma | 655874947, 642623946, 841179476 |
| Acerto | PRORICMS (FISA130) | Estadual | Pede prorrogação da suspensão de ICMS via TSS | Nenhuma | 700498179 |
| Acerto | RESTICMSST (MATA959, FISR017) | Estadual | Controla crédito de ICMS-ST | Nenhuma | 702350512 |
| Inteligência | TIT (FISA318) | Todas | Painel de tributos atuais e simulação CBS/IBS | **Alta** | 919061294 |

### 1.2 Arquivos federais

| Grupo | Obrigação/rotina (código) | Esfera | Para que serve | Relevância para serviços | pageId |
|---|---|---|---|---|---|
| SPED | SPEDFISCAL (EFD ICMS/IPI) | Federal/estadual | Escrituração de ICMS e IPI (e ISS no DF) | Baixa fora do DF | 652398035 |
| SPED | Complementos, H010/H020, inventário, E115/1925, mensagens C195/D195, TES, cadastro de produto | Federal/estadual | Apoio ao SPED Fiscal | Baixa | 702823719, 702825120, 702821462, 702823009, 1015135458, 1015564285, 702823280, 702824302 |
| SPED | Pagamentos eletrônicos, AM Dec. 43.281, RS IN 41/2023, SP CAT66/2018, recibo de transmissão | Estadual | Exigências específicas | Nenhuma ou baixa | 754623335, 714234804, 824912409, 702821923, 702822837 |
| Arquivo | DCTF (MATA978) | Federal | Débitos e créditos federais | Ver nota na seção 2.7 | 655865674 |
| Arquivo | PER/DCOMP (MATA950, PERDCOMP.INI) | Federal | Restituição e compensação | Média (retenções) | 672567573 |
| Arquivo | PER/DCOMP Web ressarcimento IPI | Federal | Lote para o e-CAC | Nenhuma | 1100068432 |
| Arquivo | CONV115 e RSCONV201 | Estadual | Documentos de comunicação e energia | Só telecom | 700502464, 837287044 |
| Arquivo | GNREON, GNREWS (e cadastro extra), GIAST | Estadual | Guias e ICMS-ST | Nenhuma | 700502517, 700501699, 700503940, 643557353 |
| Arquivo | DCRE, FCI, INOVAR, RECOPI | Federal | Importação, indústria, papel imune | Nenhuma | 655862290, 632836444, 655857696, 655881429 |
| Outros países | DIOT México (4 páginas + 4 páginas 2025) | Exterior | Declaração mexicana | Fora do escopo | 549491704 e filhas |

### 1.3 Arquivos estaduais (só catálogo)

| Obrigações (pageId) | UF |
|---|---|
| ALDAC (644019361) | AL |
| AMDCIM (605857816), AMDIA (652389493), AMDTERESST (539532642), AMIN242 (700503360), AMWSSINAL (672568823) | AM |
| BADPD (706926126) | BA |
| ESDIEF (672567505), ESDOT (672566416) | ES |
| MGAPUEST (672569054), MGDAPI (655859868), MGSCANC REF (742211744), MGSCANC (655874259), MGSICCA (672568277), MGSINT (698289143), MGVAF (672569374) | MG |
| PEDESTDA (644287420), PEGIA (672567289), PRODEPE (718964161, 718436171) | PE/nacional |
| PRADRCST (545255968), PRCADPRO (644014717), PRSISCRED (672568810) | PR |
| ROSIEN (672568267) | RO |
| RSDECEST (672569460) | RS |
| SCDCIP (644013676), SCDIME (655881026) | SC |
| CAT06 (644018298), CAT15 (644017546), CAT79 (655859544), CAT83 (640694285), CAT102 (655879818), CAT133 (655880491), CAT207 (631856241), CONV128 (700498233), GNRE lote (700501143) | SP |
| TODIF (655870796), TOGIAM (672567555) | TO |
| SCANC (631833183), SINTEGRA (697724784) | Nacional |

Para serviços: CAT79 e CAT06 tratam comunicação e energia. PEDESTDA tem DIFAL e antecipação. O resto é mercadoria.

### 1.4 Arquivos municipais (ISS)

Legenda: P = prestados, T = tomados. Salvo indicação, rotina MATA950.

| UF | Município | Obrigação e arquivo | P/T | pageId |
|---|---|---|---|---|
| Vários | Usuários ISSNET | ISSNET.INI | P e T | 631834271 |
| Vários | GISS Online | GISSCON.INI, NOVAGISS.INI | P e T | 643306559 |
| Vários | Leiaute IPM Fiscal | rotina FISA205 | P e T | 471947204 |
| CE | Fortaleza | ISS eletrônico, ISSFORT.INI | P e T | 698290690 |
| ES | Vitória | DMS, ISISS.INI | P e T | 700496695 |
| ES | Serra | ISSARU.INI | P e T | 868239235 |
| GO | Goiânia | REST (serviços de terceiros), RESTGO.INI | T | 672568063 |
| MG | Belo Horizonte | DES-BH | P e T | 698290652 |
| MG | Contagem | DEISSMG.INI | T (e NF não eletrônicas) | 697728004 |
| MG | Nova Lima | ISSNOVAL.INI | guia ISS digital | 698294856 |
| MG | Uberlândia | DMS, DMSUBER.INI | P e T | 700497343 |
| MS | Campo Grande | DMS, DMSCG.INI | P e T | 750402618 |
| MT | Várzea Grande | DMS, DESVG.INI (ISSVG.INI morreu) | P e T | 700498100 |
| PE | Recife | DSRE (RECDSRE.INI) e DS (DSRECIFE.INI) | T / P e T | 700497032 |
| PE | Recife | NFS-e/RPS, NFERE.INI | P | 700500103 |
| PE | Jaboatão | DMS, ISSJABO.INI (o texto cita também ISSJABOA) | P e T | 784211904 |
| PR | Curitiba | ISSCURIT.INI | P e T | 698286185 |
| PR | Maringá | DMS-e, ISSMAR.INI | P e T | 698291018 |
| RJ | Rio de Janeiro | NFS-e Carioca, NFERIO.INI | P (RPS) | 700502280 |
| RJ | Niterói | rotina FISA215 | P e T | 532657080 |
| RJ | Volta Redonda | SIMPLISS RPS, NFEVRSIM.INI | P | 700498258 |
| RJ | Duque de Caxias | ISS Tomador, FISA306 | T | 600826759 |
| RJ | Cabo Frio | DMSDF, ISSCABOF.INI | P (NFS-e) | 672569670 |
| RJ | Resende | DES, DESRES.INI | P e T | 698294732 |
| RJ | Paraty | DMS-e, ISSPRTY.INI | P e T | 698292634 |
| RN | Natal | DDS, DDSRN.INI | P e T | 700498383 |
| RS | Porto Alegre | ISSQNDEC (leiaute XML) | P e T | 698293864 |
| RS | Canoas | DMS-e, CANOAS (XML), aglutina filiais | P e T | 672567219 |
| RS | Caxias do Sul | DMST-e, FISA307 (XML) | T | 648028328 |
| RS | Caxias do Sul | DMSCX.INI (sendo descontinuado para a DMST-e) | P e T | 672566697 |
| SC | Joinville | ISS eletrônico, ISSJOINV.INI | P e T | 697728369 |
| SC | Joinville | DIR Eletrônica (ISS retido), DIRJOINV.INI, MV_SERVJOI | T | 698286674 |
| SC | Florianópolis | SEFINNET: relatório MATR976 (não é arquivo) | P e T | 702822754 |
| SP | São Paulo | DES: DES_NFS.INI (emitidas) e DES_NFE.INI (tomados) | P e T | 700498142 |
| SP | São Paulo | NFS-e/RPS em lote, NFESP.INI | P | 700501853 |
| SP | São Paulo | CPOM, CPOMSP.INI | T | 700501291 |
| SP | Barueri | RPS e retenções, NFEBARUE.INI | P | 700500498 |
| SP | Campinas | DMS, DMSCAMP.INI | P e T | 650503789 |
| SP | Campinas, Sorocaba e João Pessoa/PB | Tomados de outro município, FISA311 | T | 747327631 |
| SP | São José dos Campos | GISS Tomador de outro município, FISA305 | T | 578632139 |
| SP | Osasco | DMS (EISSOS.INI) e NFS-e (NFEOSA.INI) | P e T / P | 698293676, 698294800 |
| SP | Itaquaquecetuba | ISSITA.INI e NFEITA.INI | P e T / P | 698291793, 698291704 |
| SP | Santana de Parnaíba | NFESAN.INI | P | 700496895 |
| SP | Itapevi | DMS, ISSITAPE.INI | P e T | 697245234 |
| SP | Arujá | ISSARU.INI | P e T | 731903310 |
| SP | Embu das Artes | SIMPLISS.INI | P e T | 697728356 |
| SP | Piracicaba | SIMPPIRA.INI | P e T | 698294799 |
| SP | Araras | CSM, CSMISS.INI | P e T | 700497820 |
| SP | Indaiatuba | DEISS.INI | P e T | 698287674 |
| SP | Jacareí | ISSJAC.INI | P e T | 698292791 |
| SP | Taubaté | E-ISS, ISSTAUB.INI | P e T | 700496939 |
| SP | Sumaré | SIGISS, SISUMARE.INI | P e T | 700497575 |
| SP | Votorantim | GEISVOT.INI | T | 700497279 |
| SP | Araçoiaba da Serra | ARACOI.INI (XML) | T | 700500682 |
| SP | Bebedouro | GISSBEBT.INI e GISSBEBP.INI | P e T | 672569783 |
| Vários | Bitributação ISS (CEPOM/CPOM), FISA090 | cálculo, não é arquivo | P e T | 700503492 |

## 2. Obrigações relevantes para serviços

### 2.1 Declarações municipais via MATA950

**Rotina:** Miscelânea > Arquivos Magnéticos > Instruções Normativas (MATA950).

**Passos comuns:**
1. Copie o `.INI`/`.XML` do município para `\SYSTEM`.
2. Informe data inicial, data final, nome da instrução (sem extensão), arquivo e diretório destino.
3. Responda o wizard específico: tomados, prestados ou ambos; inscrição municipal; retenção.
4. Importe o texto no programa da prefeitura.

**Pontos que mudam por município:**
- Alguns ignoram o "Arq. destino" e geram nomes fixos (ISSNET [631834271], Taubaté [700496939], Nova Lima [698294856]).
- ISSNET exige barra no fim do diretório [631834271].
- Vários oferecem "Seleciona Filiais?" e "Aglutina Obrigação?" para mesmo CNPJ e IM. Exige DbAccess. O TDN manda validar com o jurídico.

**Parâmetros recorrentes:**

| Parâmetro | Uso |
|---|---|
| MV_F3RECIS | Retenção de ISS pelo livro (T) ou pelo cadastro A1/A2_RECISS (F). Use T se o pedido decide a retenção |
| MV_NFEINSC | Inscrição municipal do contribuinte |
| MV_CIDADE | Nome do município, igual ao dos cadastros, sem acento |
| MV_TPSERIE, MV_SERIEPA, MV_F1SERIE, MV_F2SERIE, MV_F1MODNF, MV_F2MODNF | De-para de série e modelo |
| MV_CODBSC | Campo da SF3 com código de serviço ou CNAE |
| MV_CODOBRA, MV_CODOBR2 | Campo com código da obra (construção civil) |
| MV_IMA1, MV_IMA2 | Campo da SA1/SA2 com inscrição municipal |

**Cadastros e tabelas:** SF3/SFT (base de tudo), SA1, SA2, SB1 (B1_CODISS, B1_CNAE), SM0.

**Relacionamento de código de serviço (MATA963, tabela CDN):** obrigatório quando o código do município difere da LC 116. No IPM, movimento sem relacionamento fica fora do arquivo [471947204, 700497575].

**Destaques por município:**
- **BH** [698290652]: campos na SF4 (F4_CTBHISS, F4_CSBHISS, F4_MTRTBH, F4_CFEXT) e MV_CDDESBH.
- **São Paulo** [700498142, 700501853]: DES em dois INI. NFS-e exporta RPS e importa retorno (MATA915), com número em F2/F3/FT_NFELETR. MATA916 imprime o RPS.
- **São Paulo e Rio** [700501853, 700502280]: o TDN pede atenção a MV_TRNDISS, MV_RNDISS (truncar no Rio), MV_NFECONJ, MV_ESPECIE (RPS) e MV_MAPARES.
- **GISS Online** [643306559]: desde 01/09/2021 o leiaute é por campos obrigatórios. Parâmetros MV_GISSOBR, MV_GISSBAN, MV_GISSPUB, MV_GISSCOD, MV_GISSISS.
- **Recife e Resende** [700497032, 698294732]: com ISS retido pelo tomador, a competência segue o pagamento do título.
- **Contagem** [697728004]: não reenvie NFS-e já registrada na prefeitura. Envie tomados e notas não eletrônicas.

**Cuidado:** as páginas descrevem leiautes antigos, vários de RPS. Não assuma que o município ainda os aceita. Valide no portal da prefeitura, sobretudo com a NFS-e padrão nacional. A transmissão de NFS-e atual (TSS/TOTVS Transmite) não está neste recorte.

### 2.2 ISS de outro município: CEPOM/CPOM

- **Cálculo** [700503492]: tabela CLI (cadastro por município, rotina FISA090) e CC2_CPOM. O imposto aparece como "ISS-CPM" no documento de entrada (MATA103) e na planilha do pedido (MATA410). Pede MV_ISSXMUN.
- Tomador: retém e abate do título do fornecedor. Prestador sem cadastro: destaca o segundo ISS e abate do título a receber.
- **Declaração CPOM-SP** [700501291]: CPOMSP.INI, campo A2_CPOMSP e MV_CODSERV.
- O STF julgou inconstitucional a retenção por falta de cadastro (Tema 1020). Isso é conhecimento meu, não do TDN. Confirme com o fiscal antes de configurar.

### 2.3 SPED Fiscal (EFD ICMS/IPI)

- **Rotina:** SPEDFISCAL. Importação de códigos: IMPSPED. Tabelas CDO, CC6, CCK, CDY, CE7 [652398035].
- **Serviços:** o **Bloco B (ISS)** é só do DF, desde 01/2019. Exige perfil A e apuração FISA300 antes [500292737]. Sem ela, o B470 não sai.
- MV_DFSRVAC = .F. manda NFS-e do DF para o A100 da EFD Contribuições [715144991].
- Transporte usa D100. Comunicação usa D500. Depende de ICMS.
- **Reforma (leiaute 021, jan/2027):** VL_DOC de C100/C500/D100/D700/D750 passa a somar IBS, CBS e IS, conforme a regra do Configurador. VL_OPR dos analíticos e VL_CONT_IPI (E510) não somam.
- **Ind.Benefic.** (LC 214): campos CJA_INDBEN, CJW_INDBEN e CDA_INDBEN. Depende da expedição contínua de 15/12/2026. Sem o campo, o sistema não avisa e o PVA rejeita.

### 2.4 EFD Contribuições ⚠️ pré-2027

- **Rotinas:** apuração FISA001 (Miscelânea > Apurações) e arquivo FISA008 (ou SPEDPISCOF). Apure antes de gerar: o bloco M lê a apuração.
- **Não use** a MATA996 antiga para apurar [715144991].
- **Pré-requisitos:** logar na matriz centralizadora. Período dentro de um mês. CST, natureza da receita (CCZ), código de base de crédito e códigos importados. MonoThread usa procedure (CFGX051M). MultiThread: MV_SPDCQTH (0 a 5).
- **Perguntas:** período, livro, filiais, tributos (PIS/COFINS, CPRB ou ambos), regime (não cumulativo, cumulativo competência, cumulativo caixa, misto), diferimento, gera título.
- **Bloco A (serviços):** A100/A170 vêm da SFT. MV_DESBASC define a data de execução (fim do mês ou emissão). O pedido permite informar a data. MV_EFDSERI zera séries. MV_SPDCGPP trata consumidor final. PEs: SPDFIS11, SPDPIS05, SPEDPROD.
- **Cumulativo (lucro presumido):** F500 (caixa) ou F550 (competência). Caixa usa as baixas do Financeiro.
- **Outros registros:**

| Registro/tema | Rotina e tabela | pageId |
|---|---|---|
| F100 receitas sem NF e sem título | "Demais Documentos" FISA048, CF8, LP 609/6A9 | 715150877 |
| F600 retenções manuais | "Demais Retenções", CLG | 715153459 |
| Saldo de retenções | campo "Reserva Ret.", ressarcimento, compensação | 556879881 |
| F700 deduções | "Deduções Diversas" | 718438184 |
| Ajustes M110/M510 e afins | FISA042 | 715145107 |
| CPRB por documento | MV_CPRBNF, MV_CPRBATV, F4_CALCCPB | 715145691 |
| 0120 período sem movimento | FISA089, CKN | 715147248 |
| M205/M605 códigos de receita | regras na "Importação Códigos EFD" | 715147293 |
| Bloco I (financeiras, saúde, seguros) | MV_INTBLCI (4 = contábil) | 334338893 |
| Agendamento | Smart Schedule, 12.1.2410+ | 844256691 |
| Conferência | SmartView (FISR101 descontinuado na 2510) | 715145055 |

- **LC 224/2025** (redução de 10% em benefícios federais): o Bloco M precisa do ajuste por documento. Cálculo auxiliar no Configurador com tributo **sem** ID de tributo, ou ajuste manual na FISA042. O cálculo da TES não muda [1058471513, 1058471328].
- Há ainda páginas de cooperativa, monofásico, ZFM, ST de motos, diferimento, estorno de créditos, CT-e e BP-e substituídos. Pouco uso em serviços.

### 2.5 Simples Nacional

Ver seção 3.3.

### 2.6 DIRF e EFD-Reinf

- Não há página de Reinf nem de DIRF neste recorte.
- A DCTF cita E2_DIRF e E2_CODRET apenas para montar o título trimestral [655865674].
- Estude Reinf no TAF e no Financeiro (ver `estudos/taf-como-funciona.md`).

### 2.7 DCTF e PER/DCOMP

- A página da DCTF (MATA978) descreve versões até 2011 em diante, por validador próprio. Hoje a entrega é pela DCTFWeb/MIT (conhecimento meu, não do TDN). Não prometa a MATA978 sem validar [655865674].
- Parâmetro MV_DCTFCDG fixa o diretório.
- PER/DCOMP (INI PERDCOMP e SRF0313x) gera arquivo de leiaute antigo. Há campos de retenção na SF2 [672567573].

### 2.8 Reforma (CBS/IBS)

- Este recorte **não tem** apuração de CBS/IBS nem apuração assistida.
- Há só o TIT (simulação e visão), o SPED leiaute 021 e o aviso de fim dos campos fiscais da TES.
- O TDN avisa: em 2027 o cálculo passa a ser só pelo Configurador de Tributos (FISA170) [642621812]. Outra página fala em "a partir da 12.1.2610" [655874947].

## 3. Apurações

### 3.1 ISS (MATA954) [654295834]

**Onde:** Miscelânea > Apurações > ISS.

**Como funciona:**
- Lê as notas do período e separa por município.
- Deduz materiais e subempreitada (construção).
- Gera título e guia. Contabiliza se você pedir.
- Aceita ajustes manuais de débito e crédito na aba de apuração. A aba "Por município" não muda.

**Perguntas:** mês, ano, livro, tipo (decendial a anual), período, arquivo anterior, moeda, gera título, lançamento contábil, filiais, gera guia, tabela progressiva, seleciona filiais, valida CNPJ + IM.

**Onde o ISS é devido:**
- B1_MEPLES: 1 = estabelecimento do prestador (EP, padrão se vazio), 2 = local de execução (LES).
- Saída LES: C5_ESTPRES e C5_MUNPRES. No pedido, vale o produto do **primeiro item**.
- Entrada LES: F1_ESTPRES e F1_INCISS.

**Fornecedor (prefeitura) do título, em ordem:** C5_FORNISS (ou DUY_CODFOR no TMS), CE1_FORISS com produto, CE1_FORISS sem produto, MV_FPADISS, vazio. Vazio não gera título.

**Cadastros:**

| Item | Conteúdo |
|---|---|
| FISA010 (CC2) | Deduções de material e serviço, percentuais, dia de recolhimento, CC2_BASISS (regra de Barueri) |
| FISA052 (CE1) | Alíquota por município e serviço, retém? (CE1_RETISS), dentro/fora/ambos (CE1_RMUISS), códigos do prestador e do tomador, fornecedor |
| FISA053 (CE2) | Amarração entradas x saídas (abatimento) |
| TES | F4_DUPLIC = S para gerar título |
| Natureza | ED_CALCISS |
| Cliente/pedido | A1_RECISS, C5_RECISS |

**Parâmetros:** MV_ISSXMUN (.T.), MV_FPADISS (código ou CÓDIGO;LOJA; sem loja, exige loja 00), MV_MUNIC, MV_DESCISS, MV_TPABISS, MV_DEDISS (1 baixa, 2 emissão), MV_VRETISS, MV_ISSAJU, MV_TABABAT (SD1 ou SD3), MV_INTPMS, MV_ISS, MV_CONSCGC.

**Obsoletos:** MV_ISS_COF, MV_ISS_CSL, MV_ISS_PIS, MV_ISS_IRF.

**Cuidados:**
- MV_VRETISS não impede a escrituração do ISS retido quando A1/C5_RECISS indicam retenção.
- Com MV_INTPMS = S não dá para abater pelo botão "Abat. ISS" do pedido.
- Aglutinação por CNPJ + IM só em DbAccess. Valide com o jurídico.

### 3.2 ISS Bloco B, DF (FISA300) [500292737]

- Inclua no menu. Inclui movimentos COSIF (FISA093, tabela CLL), sociedade uniprofissional e valor mensal por profissional.
- Tabelas F1N (apuração), F1O, F1P, F1Q (deduções), F1R (títulos), F1S, F1T (município: fornecedor, natureza, vencimento), F1U.
- Status F1N: 1 apurado, 2 título, 3 título e contabilizado, 4 parcial. LPs 750 e 751.
- Não gera título do ISS substituto. Ele já nasce na retenção.
- Tomado com retenção entra no mês do **pagamento**. Prestado com retenção entra no mês da emissão. Exterior: MV_SPDBIFE = 2 usa a emissão.
- Em FT_RECISS, o "retido" é 2 na entrada e 1 na saída.

### 3.3 Simples Nacional (FISA153) [642621812]

- Apura IRPJ, CSLL, PIS, COFINS, IPI, CPP, ICMS e ISS por atividade. Serve para conferir o PGDAS. Não transmite.
- Regime competência ou caixa. Parâmetros MV_CODREG, MV_DTINISI (vazio = mais de 13 meses), MV_DTMREG (mudança para caixa).
- Filiais em estados com sublimites distintos: deixe MV_CODREG e MV_DTINISI exclusivos.
- A MATA924 é legado (até 12/2017).

### 3.4 ICMS (resumo) [270894388, 484694802]

- MATA953. Lê livros (SF3) e lançamentos por documento (CDA). Grava CDH (apuração do período) e arquivos .IC/.ST. Gera título e guia.
- Sub-apuração: CC6_SUBAP, CDO_SUBAP, MV_APUSEP. Registros 1900.
- Para serviços, só importa em transporte e comunicação.

### 3.5 CBS/IBS

Não há rotina de apuração neste recorte.

## 4. Acertos Fiscais e TIT

### 4.1 Acertos Fiscais

- A pasta do TDN está em rascunho [654100120]. As duas filhas publicadas são de ICMS: PRORICMS e RESTICMSST.
- A rotina de acerto de livro (MATA900) não tem página aqui. É citada em MGSINT e nas declarações (tratamento de F3_RECISS).
- Para serviços: corrigir livro é último recurso. Corrija a origem (TES, regra, nota) e reprocesse. Essa recomendação é minha.

### 4.2 TIT, Totvs Inteligência Tributária (FISA318) [919061294]

**O que é:** painel PO-UI em Miscelânea > Inteligência Tributária. Mostra ICMS, ISS, IPI, PIS/COFINS, retenções e reforma. É consulta e simulação. Não apura nem declara.

**Pré-requisitos:**
- Release 12.1.2310 ou superior (cabeçalho cita 12.1.23.10).
- Licença **4284**.
- SmartView integrado (REST no ar) e Smart Schedule ativo.
- Onboarding: valida release, LIB, fontes e tabelas fato, e faz a carga inicial.

**Visões úteis para serviços:**
- ISS: retido x devido, por mês e município.
- Financeira: retenções pagas e em aberto; natureza de rendimento (federal).
- NCM/NBS: tributos por item.
- Simples Nacional: compras de optantes.
- Reforma: carga atual x CBS/IBS por UF e município, 2025 a 2027, e simulador IVA Dual 2033.

**Cuidados:**
- O simulador usa CBS 9,3% e IBS 18,7% como padrão (total 28%). São premissas editáveis. Ajuste antes de mostrar ao cliente. Reduções: 30 a 100%.
- A visão de PIS/COFINS soma todos os CSTs. Não bate com a apuração.
- A visão de ISS exige F4_ISS = S, F4_LFISS tributado e A1_RECISS = S (conforme o FAQ). ISS só por natureza financeira não aparece.
- Duplicidade na SF3 trava o onboarding.
- O agendamento atualiza 12 meses até a véspera.
- O TDN inverte os textos de "ISS devido" e "ISS retido" em alguns cards. Confira os números contra o livro.
- RPO segregado: aplique a atualização no RPO da aplicação e do REST. Reinicie o REST.

## 5. Armadilhas e cuidados

1. **INI ausente ou velho.** O arquivo do município precisa estar em `\SYSTEM`. Valide o leiaute vigente com a prefeitura.
2. **Menu sem a rotina.** Várias páginas mandam incluir pelo CFGX013 (FISA300, FISA305/306/307/311, FISA318).
3. **MV_F3RECIS errado.** A retenção declarada fica diferente do livro.
4. **Competência do ISS retido.** Varia: pagamento (tomados no Bloco B, Recife, Resende) ou emissão. Concilie por município.
5. **CE1 e fornecedor incompletos.** A apuração mostra município em branco e não gera título.
6. **A2_COD_MUN e A2_EST da prefeitura** precisam estar certos.
7. **B1_MEPLES** no primeiro item decide o município do pedido inteiro. Não misture EP e LES no mesmo pedido.
8. **MATA963 sem de-para.** O movimento some do arquivo (IPM).
9. **Aglutinar filiais** só com mesmo CNPJ e IM, em DbAccess, com aval jurídico.
10. **EFD Contribuições:** apure (FISA001) antes de gerar. Não use a MATA996. Encerre o uso para fatos de 2027 em diante.
11. **DCTF e PER/DCOMP** no TDN estão desatualizados. Não são base para escopo.
12. **TES perde os campos fiscais** na transição para o Configurador. Planeje a migração já.
13. **Ind.Benefic.** falha em silêncio sem a expedição contínua de 15/12/2026.
14. **TIT não é apuração.** Não use para fechar imposto.

## 6. Lacunas deste recorte

- Sem EFD-Reinf, DIRF, DCTFWeb, NFS-e nacional, apuração CBS/IBS, apuração assistida e split payment.
- Pastas em rascunho no TDN: Apurações, Acertos Fiscais, Arquivos Estaduais e Federais.
- Faltam municípios comuns em serviços neste recorte. Se o município do cliente não está na seção 1.4, confirme o INI no portal da TOTVS ou avalie a DES pela própria NFS-e.
