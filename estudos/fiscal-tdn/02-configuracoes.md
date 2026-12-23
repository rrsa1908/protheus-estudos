# Resumo de estudo: Configurações - Fiscal - P12 (TDN, lido em 23/12/2026)

Fonte: `C:\TOTVS\notas-tdn\fiscal-20261223\secoes\configuracoes-fiscal.md` (175 páginas. Sem conteúdo publicado: rascunhos 2, 6, 8, 11, 43, 110 e 137; vazias ou só índice: 1, 3, 4 e 14. Ver seção 1).
Leitor: consultor de implantação, Protheus 12.1.2510, foco em serviços e reforma.
Marcação: **⚠️ pré-2027** = configuração de PIS/COFINS/PCC (extintos em 01/01/2027).

Páginas lidas por inteiro: TES (111, 112, 35, 45, 38, 30, 39, 25, 26, 32, 27, 146, 33), ISS (19, 134, 16, 13, 124), IRRF (10, 94, 95, 96, 97), INSS (8, 89), CSLL/PIS-COFINS (21, 101), órgão público (143, 145), rotinas automáticas (118, 116, 133, 106, 117, 121, 119, 120, 126), entrega futura (128), TES de frete (34, parcial).

> Nota: nas listas "rascunhos 2, 6..." e "Páginas lidas por inteiro" os números são o **#** do catálogo (seção 1). Nas seções 2 a 8 as referências já foram convertidas para o pageId real do TDN.
Páginas só pelo título: as demais (ICMS, ICMS-ST, IPI, fundos, PIS/COFINS de cálculo, FCI, NF-e, etc.).

---

## 1. Catálogo das 175 páginas

Legenda de relevância: **Alta** (serviços), **Média** (indireta: TES, rotina, parâmetro comum), **Baixa** (ICMS, IPI, ST, fundos, comércio), **Nula** (utilitária ou não se aplica a serviços).

| # | Grupo | Configuração (sigla) | Para que serve | Relevância para serviços | pageId |
|---|---|---|---|---|---|
| 1 | Índice | Configurações - Fiscal - P12 | Índice dos grupos de configuração | Nula | 514456601 |
| 2 | Índice | Cadastros e Parâmetros (rascunho) | Sem conteúdo publicado | Nula | 653144946 |
| 3 | Índice | Funções Disponíveis | Índice das funções de apoio | Nula | 655856010 |
| 4 | Fundos | Fundos e Contribuições (vazia) | Índice de fundos estaduais | Baixa | 653143238 |
| 5 | ICMS | ICMS (índice) | Índice das configurações de ICMS | Baixa | 653143266 |
| 6 | ICMS-ST | ICMS-ST (rascunho) | Índice de substituição tributária | Baixa | 653143971 |
| 7 | Importação | Importação (índice) | Índice de importação | Média | 653147856 |
| 8 | INSS | INSS (rascunho) | Índice de retenção de INSS | Alta | 654102732 |
| 9 | IPI | IPI (índice) | Índice de IPI | Baixa | 653145507 |
| 10 | IRRF | IRRF (índice) | Índice de retenção de IRRF | Alta | 653143855 |
| 11 | ISS | ISS (rascunho) | Índice de ISS | Alta | 700503280 |
| 12 | PIS/COFINS | PIS e COFINS (índice) | Índice de PIS/COFINS | Média ⚠️ pré-2027 | 653144003 |
| 13 | Rotinas automáticas | Rotinas Automáticas (índice) | Lista das ExecAuto fiscais (MATA080, 089, 103, 910, 920, 943 etc.) | Alta | 702350590 |
| 14 | Outras | Outras Configurações (rascunho) | Índice de outras configurações | Nula | 653143958 |
| 15 | LANPAD | Lançamento padrão antecipação ICMS | Códigos contábeis da antecipação de ICMS | Baixa | 871522919 |
| 16 | LANPAD | LANPAD apurações ISS, IPI, PIS, COFINS, ICMS | Códigos 750/751 (ISS), 605-608 (PIS/COF) e demais apurações | Alta (750/751) ⚠️ pré-2027 (605-608) | 642633714 |
| 17 | Parâmetros | PARÂMETROS - ICMS | Parâmetros de ICMS por operação | Baixa | 702349650 |
| 18 | Parâmetros | PARÂMETROS - ICMS-ST | Parâmetros de ICMS-ST | Baixa | 702350252 |
| 19 | Parâmetros | PARÂMETROS - ISS | Parâmetros de ISS (rotina descontinuada em 31/10/2024) | Alta | 701692625 |
| 20 | Parâmetros | PARÂMETROS - Outras Configurações | Parâmetros diversos (NFS, notas, arredondamento) | Média | 702350606 |
| 21 | Parâmetros | PARÂMETROS - PIS-COFINS-CSLL | Rateio de PIS/COFINS/CSLL/IRRF/INSS/ISS nas parcelas; desconto PIS/COF | Alta (CSLL, rateio) ⚠️ pré-2027 (PIS/COF) | 701693213 |
| 22 | TES | Base de ICMS com desconto condicional | Base de ICMS quando há desconto condicional | Baixa | 706119416 |
| 23 | TES | Diferencial de alíquota sem reduzir base | Cálculo de DIFAL sem redução | Baixa | 705462168 |
| 24 | TES | ICMS conforme Lei 9.480 - MT | Regra estadual de ICMS (MT) | Baixa | 706117772 |
| 25 | TES | F4_AGREG (agrega valor) | Como a TES trata o valor no total (inclui deduções de ISS) | Alta | 705461928 |
| 26 | TES | F4_DESCOND sobre base do ISS | Desconto condicional não deduz da base do ISS | Alta | 706119992 |
| 27 | TES | TES uso/consumo (CFOP 1556) | Configuração de TES de uso e consumo | Baixa | 706118700 |
| 28 | TES | ICMS dispensado | TES com ICMS dispensado | Baixa | 706118422 |
| 29 | TES | Consignação industrial | TES de consignação | Baixa | 702351993 |
| 30 | TES | Cópia de TES - MATA080 | Copia o cadastro SF4 (não copia filhos) | Média | 705461414 |
| 31 | TES | Desconto condicional da base do ICMS | Desconto condicional no ICMS | Baixa | 706118921 |
| 32 | TES | Desconto na base de ISS (São José do Rio Preto) | Desconto incondicional antes ou depois da redução de ISS (F4_DESCISS, F4_BASEISS) | Alta | 705461460 |
| 33 | TES | Diferimento parcial ICMS e ICMS-ST | F4_ICMSDIF = 5 (diferimento com ST) | Baixa | 706118397 |
| 34 | TES | Frete autônomo | F4_FRETAUT: ICMS sobre frete autônomo | Média | 705460461 |
| 35 | TES Inteligente | Funcionamento do campo FM_ORIGEM | TES por origem do produto (lote), só saída | Média | 977200188 |
| 36 | TES | Redução de base de ICMS | Redução de base | Baixa | 705460724 |
| 37 | TES | Redução de base e ICMS diferido | Redução com diferimento | Baixa | 705461967 |
| 38 | TES | Réplica de TES e TES Inteligente | Replica SF4/SFM para outras filiais (MV_FISCOPY) | Alta | 706118162 |
| 39 | TES | Situação tributária F4_SITTRIB | Grava CST/CSOSN em D1/D2_CLASFIS e FT_CLASFIS | Média | 706120657 |
| 40 | Função | FisGetEnd | Separa logradouro e número | Nula | 655861471 |
| 41 | Função | FisGetSer | Converte série de documento | Baixa | 655863228 |
| 42 | Função | FisGetTel | Separa DDD, DDI e telefone | Nula | 655864982 |
| 43 | Função | IE (valida inscrição estadual; rascunho) | Valida IE | Baixa | 655857965 |
| 44 | Função | MaColsToFis | Alimenta arrays do motor fiscal | Média | 655872824 |
| 45 | Função | MaTesInt | Processa a TES Inteligente (busca a TES) | Alta | 655875313 |
| 46 | Função | SpoolGetMask | Máscara de spool | Nula | 656052490 |
| 47 | Função | xFunCodSef | Códigos SEFAZ de status | Baixa | 656054460 |
| 48 | Função | xFunGetDir | Manipulação de arquivos | Nula | 655859360 |
| 49 | Função | xMagLeWiz | Leitura de TXT | Nula | 655875900 |
| 50 | Fundos | FUNRURAL | Contribuição sobre produtor rural (INSS em retenção) | Baixa | 336407064 |
| 51 | Fundos | FUST/FUNTTEL | Fundo de telecomunicações | Baixa | 642630577 |
| 52 | Fundos | FCP | Fundo de combate à pobreza (ICMS) | Baixa | 701693062 |
| 53 | ICMS | ALIQICMS | Regras de alíquota de ICMS | Baixa | 672568241 |
| 54 | ICMS | CREDPRES SC (arroz) | Crédito presumido estadual | Baixa | 799271994 |
| 55 | ICMS | CREDPRES MG (leite) | Crédito presumido estadual | Baixa | 672104303 |
| 56 | ICMS | DFESTCRED (DF) | Estorno de crédito | Baixa | 662070969 |
| 57 | ICMS | GIICMS | Guia de operações interestaduais | Baixa | 672567168 |
| 58 | ICMS | GOICMSCOMP | ICMS complementar (GO) | Baixa | 672569634 |
| 59 | ICMS | ICMCREDOUT | Crédito outorgado | Baixa | 699818173 |
| 60 | ICMS | ICMPAUTA | ICMS próprio com pauta | Baixa | 699818939 |
| 61 | ICMS | DIFAL aquisição | DIFAL em aquisição | Baixa | 567740017 |
| 62 | ICMS | ICMSDESON | Desoneração de ICMS | Baixa | 672567305 |
| 63 | ICMS | ICMSDIFAL (EC 87/2015) | Cálculo e apuração de DIFAL | Baixa | 699815598 |
| 64 | ICMS | ICMSDIF | Diferimento de ICMS | Baixa | 654111155 |
| 65 | ICMS | IEDIFAL | IE para DIFAL | Baixa | 695190614 |
| 66 | ICMS | MGREDICM | Redução de base (MG) | Baixa | 672569600 |
| 67 | ICMS | PEANTICM | ICMS antecipado para revenda (PE) | Baixa | 545646204 |
| 68 | ICMS | PEICMS | ICMS com custo da última aquisição | Baixa | 600277749 |
| 69 | ICMS | PEIMPORT | Alíquota de importação (PE) | Baixa | 672569088 |
| 70 | ICMS | RJRES13 | Benefícios fiscais do RJ | Baixa | 469449117 |
| 71 | ICMS | SEICMS | Base dupla do DIFAL | Baixa | 699818895 |
| 72 | ICMS-ST | AMTRANSPST | ST para transportadoras (AM) | Baixa | 697251999 |
| 73 | ICMS-ST | ANTICMST | Antecipação total de ST | Baixa | 616230585 |
| 74 | ICMS-ST | CARLIQST | ST com carga líquida | Baixa | 691469389 |
| 75 | ICMS-ST | CREDPRESST | Crédito presumido de ST em transporte | Baixa | 699819830 |
| 76 | ICMS-ST | ICMSST base dupla DIFAL | Base dupla de ST por diferencial | Baixa | 517127259 |
| 77 | ICMS-ST | ICMSSTDESON | ST desonerado | Baixa | 687740639 |
| 78 | ICMS-ST | ICMSST por apuração | Recolhimento de ST por apuração | Baixa | 544199553 |
| 79 | ICMS-ST | MGIVAAJUS | ST com IVA ajustado (MG) | Baixa | 699818523 |
| 80 | ICMS-ST | MTREGSIMP | ST pelo regime de estimativa (MT) | Baixa | 701692078 |
| 81 | ICMS-ST | RESICMSST | Ressarcimento de ST (FISA302) | Baixa | 573671085 |
| 82 | ICMS-ST | RJAQUIST | Custo de aquisição para base de ST (RJ) | Baixa | 697250118 |
| 83 | ICMS-ST | SPART274ST | ST, art. 274 (SP) | Baixa | 673777260 |
| 84 | ICMS-ST | SPPRZRECST | Prazo de recolhimento de ST (SP) | Baixa | 699813868 |
| 85 | ICMS-ST | STMVAAJUST | ST com MVA ajustado | Baixa | 697255920 |
| 86 | ICMS-ST | STPAUTA | ST com pauta ou MVA | Baixa | 697250317 |
| 87 | ICMS-ST | STPAUTA via exceção | ST com pauta por exceção fiscal | Baixa | 697250549 |
| 88 | PIS/COFINS | PISCOFIMP | PIS e COFINS na importação | Média ⚠️ pré-2027 | 701692033 |
| 89 | INSS | INSS - Retenção | Parâmetros e cadastros para retenção de INSS | Alta | 697252452 |
| 90 | IPI | DESTACAIPI | Crédito de IPI destacado | Baixa | 733944600 |
| 91 | IPI | IPICOMPL | Complemento de IPI | Baixa | 776530503 |
| 92 | IPI | IPINDEST | Crédito de IPI não destacado | Baixa | 662416371 |
| 93 | IPI | IPI ZFM | IPI na Zona Franca | Baixa | 741849829 |
| 94 | IRRF | Dedução simplificada autônomo | Dedução simplificada (MP 1.171/2023) no IRRF de PF | Alta | 784226438 |
| 95 | IRRF | GROSS UP importação de serviços | IRRF e PIS/COFINS/CIDE/ISS com base reajustada | Alta | 646677931 |
| 96 | IRRF | Retenção de IRRF PJ ou PF | Cálculo e cadastros do IRRF (natureza, cliente, fornecedor, produto) | Alta | 531009057 |
| 97 | IRRF | Tabela progressiva PF | Tabela CFX011 do Configurador | Alta | 695202577 |
| 98 | PIS/COFINS | Crédito presumido PIS/COF | Crédito presumido (Programa Renovar) | Média ⚠️ pré-2027 | 697254834 |
| 99 | PIS/COFINS | DEDBPISCOF | Deduções da base de PIS/COF | Média ⚠️ pré-2027 | 717693406 |
| 100 | PIS/COFINS | DEDPISCOF | Exclusão de ICMS da base de PIS/COF | Média ⚠️ pré-2027 | 758489748 |
| 101 | PIS/COFINS + órgão público | PCORGPUB | Retenção diferida de PIS/COF para órgão público (Lei 9.718, art. 7º); também usa alíquota de CSLL | Alta ⚠️ pré-2027 (PIS/COF) | 697251410 |
| 102 | PIS/COFINS | PCVEIUSA | Base de PIS/COF em veículos usados | Baixa ⚠️ pré-2027 | 697251556 |
| 103 | PIS/COFINS | PISCOF F4_PISCRED | Campo de crédito de PIS na TES | Média ⚠️ pré-2027 | 570045532 |
| 104 | PIS/COFINS | PISCOFDESP | Despesas na base de PIS/COF | Média ⚠️ pré-2027 | 714224273 |
| 105 | PIS/COFINS ST | PISCOFST | PIS/COF em substituição tributária (PCC) | Média ⚠️ pré-2027 | 697250374 |
| 106 | Reforma | [CFGTRIB] FISA164 | Perfil tributário de participantes (cliente/fornecedor) via ExecAuto/MVC | Média (reforma) | 788607214 |
| 107 | Reforma | [CFGTRIB] FISA166 | Perfil tributário de produtos | Média (reforma) | 788614355 |
| 108 | Municípios | FISA010 | Cadastro de municípios (base do ISS) | Alta | 706120921 |
| 109 | FCI | FISA061 | Arquivo magnético da FCI (rotina automática) | Baixa | 618870419 |
| 110 | Cadastro | MATA020 - fornecedor IBGE (rascunho) | Código IBGE do fornecedor (município do ISS), sem conteúdo publicado | Média | 706121419 |
| 111 | Rotina auto | MATA080 | ExecAuto de TES (SF4) | Média | 706121236 |
| 112 | Rotina auto | MATA089 | ExecAuto de TES Inteligente (SFM) | Alta | 539527505 |
| 113 | Rotina auto | MATA103 | ExecAuto de NF de entrada (MATA103 recomendado) | Alta | 702350726 |
| 114 | Rotina auto | MATA461 | ExecAuto de NF de saída | Média | 702351308 |
| 115 | Rotina auto | MATA540 | ExecAuto de exceção fiscal (F7_ISS) | Média | 706119891 |
| 116 | Rotina auto | MATA910 | ExecAuto de NF de entrada; integração de tributos da reforma | Alta | 948262833 |
| 117 | Rotina auto | MATA916 | Impressão de RPS (recibo provisório de serviço) com modelo .DOT | Alta | 765100213 |
| 118 | Rotina auto | MATA920 | ExecAuto de NF manual de saída; integração de tributos da reforma | Alta | 702352726 |
| 119 | Rotina auto | MATA930 | Reprocessamento de livros fiscais (wizard) | Média | 706119376 |
| 120 | Rotina auto | MATA930 automático | Parâmetros de reprocessamento via rotina automática (11 posições) | Média | 691445494 |
| 121 | Rotina auto | MATA943 | ExecAuto do cadastro de código de serviço (CCQ) | Alta | 706120248 |
| 122 | Apuração | RESUMEF3 | Apuração de ICMS, ISS e IPI em multi-thread | Alta (ISS) | 706120371 |
| 123 | Frete | AFRMM | Adicional de frete para a marinha mercante | Nula | 672568151 |
| 124 | Arredondamento | ARRIMP | Arredondamento de impostos (MV_RND*, MV_RNDSOBR) | Alta | 697254959 |
| 125 | Pedido | Complementos de tributos - pedido de venda | Complemento de tributo no pedido | Média | 544197211 |
| 126 | DIRF | DIRF da nota de entrada | Geração da DIRF (MV_VISDIRF, MV_AUTOISS) | Alta | 662415007 |
| 127 | EFD | EFDPISCOF registros 1100 e 1500 | Escrituração de PIS/COF (EFD Contribuições) | Média ⚠️ pré-2027 | 606079669 |
| 128 | Entrega futura | ENTFUT | NF de remessa para entrega futura (F0R, F4_IPIVFCF) | Baixa | 699815459 |
| 129 | Nota | F6_NUMERO / F6_IDDOC | Débito técnico do número do documento | Média | 1081149700 |
| 130 | ICMS | GNRENF | Guia (GNRE) e título de ICMS próprio | Baixa | 672098470 |
| 131 | Fundo | GOPROTEGE | Fundo de proteção social (GO) | Baixa | 699814082 |
| 132 | Carga tributária | IBPT | Carga tributária da Lei 12.741 (inclui ISS: código ISS, tributo ISS, F2_TOTMUN, D2_TOTMUN) | Alta | 699816286 |
| 133 | Reforma | Escrituração via Configurador por ExecAuto | Envia escrituração CST/CCT (esc_*) para F2D e CJ3 | Alta (reforma) | 1032867171 |
| 134 | ISS | ISSABNT | Arredondamento de ISS ABNT/IBGE (MV_IBGE886) para ISS.NET | Alta | 699814402 |
| 135 | ICMS | MGLEITE | Incentivo ao leite (MG) | Baixa | 672103021 |
| 136 | ICMS | MV_REBICM | Redução de base após o ICMS | Baixa | 821561071 |
| 137 | ICMS-ST | MV_UNIFST (rascunho) | GNRE unificada de ST e FECP | Baixa | 1104710810 |
| 138 | ICMS | MV_VEICICM | Base de ICMS em veículos usados | Baixa | 808010366 |
| 139 | NF | Nota técnica 2020.005 | Atualização de NF-e (campo ISS) | Baixa | 624111487 |
| 140 | NF | NFCOMPL | Nota complementar de ICMS e IPI | Baixa | 699814440 |
| 141 | NF | NF com valor zerado | Emissão de NF com valor zero (F4_VLRZERO) | Média | 631634303 |
| 142 | NF | F1_HORA/F2_HORA | Grava hora na NF manual | Baixa | 697258120 |
| 143 | Órgão público | ORGPUB | Desconto por isenção de DIFAL em venda a órgão público (A1_PESSOA, F4_AGREG D) | Média | 699814932 |
| 144 | PIS/COF | PAUTA bebidas | Valor mínimo de IPI, PIS e COFINS | Baixa ⚠️ pré-2027 | 662414801 |
| 145 | Órgão público | PBTAXA | Taxa de processamento de despesas públicas (PB) | Média | 662410820 |
| 146 | TES | F4_VLRZERO | Cria campo de valor zerado na TES | Média | 908664686 |
| 147 | ICMS | SLDICM | NF de saldo credor ou devedor de ICMS | Baixa | 642633126 |
| 148 | SPED | SPEDFIS C110 | Complemento de NF para C110 | Baixa | 618873518 |
| 149 | Transporte | FT_ESTADO / F3_ESTADO | UF em transporte interestadual | Média | 632310510 |
| 150 | Veículos | VEICNOVO | Veículos novos a consumidor final | Nula | 697255298 |
| 151 | Venda | VENPRES | Venda presencial a consumidor final | Baixa | 662413911 |
| 152 | ZFM | F4_DESCOND (cadastro de TES) | Desconto condicional na Zona Franca | Baixa | 742211561 |
| 153 | ZFM | Suframa | Desconto de ICMS, PIS e COFINS na ZFM (inclui F7_ISS) | Baixa ⚠️ pré-2027 (PIS/COF) | 605019302 |
| 154 | Fundo | AMPARA (RS) | Fundo estadual RS | Baixa | 702351977 |
| 155 | Fundo | FECEP (BA) | Fundo estadual BA | Baixa | 702350542 |
| 156 | Fundo | FECEP (PE) | Fundo estadual PE | Baixa | 702351762 |
| 157 | Fundo | FECOEP (AL) | Fundo estadual AL | Baixa | 701693416 |
| 158 | Fundo | FECOEP (SP) | Fundo estadual SP | Baixa | 702352038 |
| 159 | Fundo | FECOEP (TO) | Fundo estadual TO | Baixa | 702352078 |
| 160 | Fundo | FECOMP (MS) | Fundo estadual MS | Baixa | 702351546 |
| 161 | Fundo | FECOP (CE) | Fundo estadual CE | Baixa | 702350599 |
| 162 | Fundo | FECOP (DF) | Fundo estadual DF | Baixa | 702350742 |
| 163 | Fundo | FECOPE (RO) | Fundo estadual RO | Baixa | 702352014 |
| 164 | Fundo | FECOP (MT) | Fundo estadual MT | Baixa | 702351484 |
| 165 | Fundo | FECOP (PI) | Fundo estadual PI | Baixa | 702351795 |
| 166 | Fundo | FECOP (PR) | Fundo estadual PR | Baixa | 702351726 |
| 167 | Fundo | FECOP (RN) | Fundo estadual RN | Baixa | 702351873 |
| 168 | Fundo | FECP (ES) | Fundo estadual ES | Baixa | 702350797 |
| 169 | Fundo | FECP (RJ) | Fundo estadual RJ | Baixa | 702351842 |
| 170 | Fundo | FEM (MG) | Fundo estadual MG | Baixa | 702351626 |
| 171 | Fundo | FUMACOP (MA) | Fundo estadual MA | Baixa | 702351314 |
| 172 | Fundo | FUNCEP (PB) | Fundo estadual PB | Baixa | 702351710 |
| 173 | Fundo | FUNPOBREZA (SE) | Fundo estadual SE | Baixa | 702352060 |
| 174 | Fundo | PROTEGE (GO) | Fundo estadual GO | Baixa | 702350926 |
| 175 | Rotina auto | MATA540 via MILE | Exceção fiscal pelo Model Integrator (MILE) | Média | 844236110 |

Observação sobre a contagem: o arquivo tem 175 cabeçalhos `[pageId]`. Onze páginas não têm conteúdo para estudo: sete são rascunhos (erro "ainda não tem uma versão publicada": 2, 6, 8, 11, 43, 110, 137) e quatro estão vazias ou só com índice (1, 3, 4, 14). Para ISS e INSS, as páginas 8 e 11 são rascunhos. A regra de ISS está nas páginas 19, 32, 134, 26 e 16.

---

## 2. TES e TES Inteligente

### 2.1 TES (SF4, rotina MATA080)

Papel: o TES define como a operação é tratada. Para serviços, o TES comanda ISS, livro fiscal, CFOP, duplicata e estoque. Retenções (IRRF, INSS, PIS/COF/CSLL) ficam nas naturezas e nos cadastros de cliente e fornecedor, não no TES (pageIds 531009057, 697252452, 697251410).

Campos-chave para serviço:

| Necessidade | Campo SF4 | Como usar | pageId |
|---|---|---|---|
| Tipo da operação | F4_TIPO | E (entrada) ou S (saída) | 706121236 |
| CFOP | F4_CF | Código fiscal da operação (ex.: 1101 no exemplo) | 706121236 |
| Livro fiscal | F4_LFICM, F4_LFIPI | Tributado, isento, outros etc. Sem livro = não escritura | 706121236, 706118700 |
| Duplicata (contas a pagar/receber) | F4_DUPLIC | S gera título; N não gera | 706121236 |
| Estoque | F4_ESTOQUE | S atualiza estoque (serviço normalmente usa N) | 706121236 |
| Texto padrão | F4_TEXTO | Texto que aparece na NF/livro | 706121236 |
| Cálculo de ISS | "Calcula ISS" (nome técnico não aparece no trecho lido) | Deve ser SIM para o ISS ser calculado | 701692625 |
| Natureza de ISS | F4_ISSST | Isenta, imune, exigibilidade suspensa etc. | 701692625 |
| % redução de base de ISS | F4_BASEISS (aba Impostos) | Percentual de redução do ISS | 705461460 |
| Desconto incondicional na base de ISS | F4_DESCISS (aba Outros) | 1 = Sim (desconto antes da redução); 2 = Não (padrão) | 705461460 |
| Desconto condicional x base de ISS | F4_DESCOND | Sim: desconto não sai da base do ISS | 706119992 |
| Agregador de valor | F4_AGREG | D: deduz ICMS ou ISS na redução de base; afeta base de PIS/COF | 705461928 |
| Exceção de ISS | F7_ISS (tabela de exceção, MATA540) | Exceção por produto/município | 706119891, 605019302 |
| Valor zerado | F4_VLRZERO (criado pelo consultor) | 1 = Sim: NF pode ter valor zero (SF3, SFT, CD2) | 908664686 |
| Situação tributária | F4_SITTRIB | Grava CST em D1/D2_CLASFIS e FT_CLASFIS | 706120657 |
| Frete autônomo | F4_FRETAUT | 1 ICMS, 2 ICMS-ST, 3 ST autônomo | 705460461 |

Pontos de atenção de TES para serviços:
- O agregador F4_AGREG = D deduz o ISS do valor contábil. A dedução entra na base de PIS/COF (⚠️ pré-2027).
- F4_DESCOND = Sim tira o desconto da dedução da base do ISS (ex.: serviço 1.000, desconto 10: base 1.000 com Sim; base 990 com Não). Pageid 706119992.
- Cópia de TES (MATA080, Ações Relacionadas) copia só a SF4. Filhos (ajustes SPED, reflexos) não copiam. Pageid 705461414.

### 2.2 Escrituração fiscal saindo do SF4 (ponto crítico)

As páginas 705461460, 705460461 e 699815459 avisam: os campos de escrituração fiscal serão descontinuados do cadastro de TES (SF4) a partir da versão 12.1.2610, e a partir da 12.1.2510 para clientes novos. A configuração de tributos e escrituração passa a ser feita só no Configurador de Tributos (FISA170, menu Livros Fiscais > Atualizações > Facilitadores).

Impacto: para um cliente novo em 12.1.2510, cadastrar ISS, livro e alíquota no SF4 não é o caminho recomendado. Para cliente existente, há janela até 2610. Plano: mapear cada campo do TES de serviço para uma regra do Configurador e testar antes da virada. Pageids 705461460, 705460461.

### 2.3 TES Inteligente (SFM, rotina MATA089)

Função: escolher a TES certa a partir de tipo de operação, cliente, fornecedor, produto e outros dados. O cadastro traz a combinação e o sistema gatilha a TES no pedido ou na NF. Segmento da página 112: "Serviços".

Campos da SFM (pageId 539527505):

| Campo | Título | Obrigatório | Regra |
|---|---|---|---|
| FM_ID | Id. Regra | Sim | Na rotina automática, o programa deve informar o valor. Usar `GetSXENum("SFM","FM_ID")` |
| FM_TIPO | Tp. Operação | Sim | Tabela SX5 chave DJ (ex.: 01) |
| FM_TE / FM_TS | TES entrada / saída | Sim | Existir na SF4 e ser válida para E / S (MaAvalTes) |
| FM_CLIENTE + FM_LOJACLI | Cliente | Não (se vazio) | Existir na SA1 |
| FM_FORNECE + FM_LOJAFOR | Fornecedor | Não (se vazio) | Existir na SA2 |
| FM_EST | Estado | Não | SX5 chave 12 |
| FM_GRTRIB | Grupo tributário | Sim | Grupo tributário |
| FM_PRODUTO | Produto | Não | Existir na SB1 |
| FM_GRPROD | Grupo tributário do produto | Não | SX5 chave 21 |
| FM_POSIPI | NCM | Sim | 8 caracteres |
| FM_TIPOMOV | Tipo pedido | Sim | Tipo de movimento |
| FM_GRPTI | Grupo TI | Não | SX5 chave XJ |
| FM_TIPOCLI | Tipo cliente | Sim | Vazio = todos; F, R, L, S, X (consumidor, revendedor, produtor rural, solidário, exportação) |
| FM_GRPCST | Enquadramento IPI | Não | Tabela F08 |
| FM_CFO_O / FM_CFO_I | CFOP saída / entrada | Sim | CFOP da regra |
| FM_TPCTO | Tipo de contrato | Sim | Tipo de contrato |
| FM_DESCR | Descrição | Sim | Texto livre |
| FM_ORIGEM | Origem | Não | SX5 chave S0. Ver 2.4 |

Como a TES Inteligente escolhe a TES (função MaTesInt, pageId 655875313):
1. A função recebe: nEntSai (1 entrada, 2 saída), cTpOper (tipo de operação), cClieFor, cLoja, cTipoCF (C ou F), cProduto e, se houver, cTipoCli, cEstOrigem e cOrigem.
2. Ela busca na SFM a linha cujos campos batem com os dados informados. Campos vazios valem para todos.
3. Devolve a TES da regra encontrada (TE para entrada, TS para saída).
4. Ordem de prioridade entre campos: o parâmetro MV_OTIFOR define a ordem (exemplo com {1,2,...,10}, pageId 977200188). O trecho lido não diz o que cada número representa. Confirmar no TDN ou com a equipe de fiscal antes de assumir a regra.

Parâmetros (pageIds 977200188, 706118162, 539527505):
- MV_A410OPE = .T.: preenche o tipo de operação no pedido de venda. Sem ele, a TES não aparece no pedido.
- MV_ORILOTE = .T.: busca a origem do produto pelo lote.
- MV_OTIFOR: ordem de prioridade dos campos da TES Inteligente.
- MV_FISCOPY = "SF4/SFM": replica TES e TES Inteligente para outras filiais na inclusão (ver 2.5).

Ponto de entrada: MT089UNC (regra de chave única da SFM) e MT089DEL (validação na exclusão). Pageid 539527505.

### 2.4 Origem do produto (FM_ORIGEM, pageId 977200188)

- Só funciona em saída.
- Só vale para produto com rastreio de lote ou sublote (B1_RASTRO preenchido).
- Exige duas regras, uma para cada origem do produto (0 e 1), com FM_TIPO, FM_PRODUTO, FM_GRPROD, FM_ORIGEM e FM_TS.

### 2.5 Réplica entre filiais (pageId 706118162)

- Parâmetro MV_FISCOPY (tipo caractere; valor padrão vazio). Valores: SF4, SFM ou SF4/SFM.
- Em releases anteriores a 12.1.17, o parâmetro precisa ser criado no Configurador.
- Replica na inclusão em MATA080 e MATA089. Se o registro já existe em outra filial, não grava e avisa.
- Gera log na pasta SYSTEM, pasta FISCOPY (texto). Desde 03/2023 o log também aparece em tela.
- Só SF4 e SFM são copiadas. As tabelas filhas não.

### 2.6 Armadilhas de TES

- FM_ID não é gerado sozinho na rotina automática. Se o programa não informar, a inclusão falha ou duplica. Pageid 539527505.
- TES de serviço com F4_DESCOND = Sim não é a mesma coisa que desconto incondicional (F4_DESCISS). Verifique os dois. Pageids 706119992, 705461460.
- F4_AGREG com D mexe na base de PIS/COF: pré-2027 deve ser revisto antes de 2027. Pageid 705461928.
- MATA080 e MATA089 não copiam filhos. Ajustes SPED e reflexos da TES precisam ser refeitos na nova TES. Pageid 705461414.
- MV_FISCOPY replica para todas as filiais. Use só com a lista de filiais conferida. Pageid 706118162.
- A TES Inteligente sem MV_A410OPE não preenche o tipo de operação no pedido. Pageid 977200188.

---

## 3. ISS

### 3.1 Parâmetros de ISS (pageId 701692625)

| Parâmetro | Função | Armadilha |
|---|---|---|
| MV_ISSZERO (default .F.) | Grava ISS zero para NFS-e quando a natureza é isenta, imune ou com exigibilidade suspensa | Exige: TES com Calcula ISS = SIM, F4_ISSST = isenta/imune/suspensa. Para Simples: MV_OPTSIMP = 1 e F3_RECISS = 2 |
| MV_PRETISS (default .F.) | Porto Alegre: responsabilidade pelo ISS retido (prestador abaixo de MV_VRETISS = 200 UFM; tomador acima) | No texto da página, o nome do parâmetro de limite aparece como MV_MRETISS e como MV_VRETISS. Confirmar o nome certo no SX6990 antes de configurar |
| MV_EMIENT | Relatório MATR912: filtra por data de entrada (T) ou emissão (F) | |
| MV_VSEMENT (default .T.) | Coluna "Dia" do livro modelo 56: entrada (T) ou emissão (F) | |
| MV_VAL912 | Coluna "Valor do documento" do modelo 56: só serviços (T) ou total (F) | |

Status: a página informa que a rotina de parâmetros de ISS foi descontinuada em 31/10/2024. Para conferência, usar Livros Fiscais > Consultas > Smartview.

### 3.2 Arredondamento de ISS ABNT (pageId 699814402)

- Ativar MV_IBGE886 = .T. para seguir a regra ABNT NBR 5891/77 e IBGE 886/66 (provedor ISS.NET).
- Recomendado: MV_RNDISS = .T. junto com MV_IBGE886. Sem isso, a diferença pode passar de 1 centavo.
- Fluxo: calcula ISS item a item; soma no cabeçalho; no último item recalcula o total e aplica ABNT; a diferença (0,01) cai no último item.
- O ajuste no último item só funciona em documento de pedido de venda ou faturamento. Em outras rotinas, aplica item a item.
- Não vale para entrada, só saída.
- Ver também ARRIMP (pageId 697254959): MV_RND* e MV_RNDSOBR definem como as sobras vão para o último item. Para IRRF há dois parâmetros diferentes: MV_RNDIRRF (título) e MV_RNDIRF (itens). Para ter total igual, use MV_RNDIRF = .F. com MV_RNDIRRF = .T.

### 3.3 ISS no LANPAD (pageId 642633714)

- Código 750: apuração de ISS.
- Código 751: estorno da apuração de ISS.
- Ficam em SIGACTB > Atualizações > Entidades > Lançamento Padrão (tabelas CT5 e CVA).

### 3.4 ISS na TES e na NF (pageIds 705461928, 706119992, 705461460, 706119891, 605019302)

- F4_DESCISS e F4_BASEISS (pageId 705461460) tratam desconto e redução do ISS, para o município de São José do Rio Preto (LC 178/2003).
- F7_ISS na exceção fiscal (MATA540, pageId 706119891 e 605019302): flag de exceção de ISS.

### 3.5 Código de serviço e produto de serviço

- Produto tipo SV (pageId 765100213), com alíquota de ISS e código de serviço preenchidos.
- Cadastro de código de serviço: tabela CCQ, rotina MATA943 (pageId 706120248). Campo: CCQ_CODIGO.

### 3.6 RPS (MATA916, pageId 765100213)

- Gera recibo provisório de serviço a partir da saída do tipo RPS (MATA920).
- Modelo: arquivo RPS.DOT na pasta SYSTEM (Protheus_Data\system).
- Parâmetros da rotina: diretório do modelo, arquivo, período, cliente, RPS inicial e final, cancelados (sim/não), impressão ou gravação.
- Saída manual (Word) ou automática (PDF).
- Dados da empresa: SM0. Dados do RPS: SF3 (F3_NFISCAL, F3_ENTRADA). Dados do cliente: a página diz SA2, que é de fornecedor. Para cliente o correto é SA1. Confirmar antes de usar o modelo.

### 3.7 NFS-e (nota fiscal de serviço eletrônica)

- Este arquivo não traz uma página própria de NFS-e. NFSe aparece apenas em MV_ISSZERO (pageId 701692625).
- A página 113 (MATA103) cita a rotina MANFS2NFS para documentos de saída de serviço, mas não detalha.
- Procurar NFS-e nos outros arquivos do TDN fiscal (ex.: fiscal-raiz, faq-fiscal) antes de configurar.

### 3.8 Carga tributária municipal (IBPT, pageId 699816286)

- Tipo de registro: 1 = mercadoria, 2 = serviço.
- Código ISS e tributo "ISS". Campos: F2_TOTMUN (cabeçalho) e D2_TOTMUN (item).
- Serve para informar a carga tributária do documento (Lei 12.741/2012). Não calcula ISS.

### 3.9 Passo a passo resumido de ISS (serviço prestado a cliente)

1. Cadastrar o município (FISA010) e o código IBGE (MATA020, para fornecedor). Pageids 706120921, 706121419.
2. Cadastrar o código de serviço (MATA943, tabela CCQ). Pageid 706120248.
3. Cadastrar o produto tipo SV com alíquota e código de serviço. Pageid 765100213.
4. Criar a TES com Calcula ISS = SIM, F4_ISSST, F4_BASEISS e F4_DESCISS, se houver redução ou desconto. Pageids 701692625, 705461460.
5. Definir a natureza e a retenção no cliente (IRRF, INSS, PIS/COF/CSLL). Pageids 531009057, 697252452, 697251410.
6. Se houver arredondamento ABNT, ativar MV_IBGE886 e MV_RNDISS. Pageid 699814402.
7. Emitir pelo pedido ou pela NF de saída (MATA920 ou MANFS2NFS). Gerar RPS se o município exigir. Pageids 702352726, 765100213.
8. Conferir no Smartview o livro de ISS e a apuração (RESUMEF3, LANPAD 750). Pageids 701692625, 706120371, 642633714.

---

## 4. IRRF, INSS, CSLL e órgão público

### 4.1 IRRF (pageIds 531009057, 695202577, 784226438, 646677931)

Cadastros que fazem o cálculo (pageId 531009057):
- Natureza: ED_CALCIRF = Sim; ED_PERCIRF = alíquota.
- Cliente: A1_RECIRRF = Sim (recolhe IRRF); A1_ALIQIR (alíquota opcional); A1_ABATIMP = 1 (calculado pelo sistema).
- Fornecedor: A2_CALCIRF (2 = cálculo na baixa do título principal; o valor 1 não aparece no trecho lido); IRRF Prog = Sim (PF usa tabela progressiva); A2_MINIRF (valor mínimo: 1 ignora MV_VLRETIR, 2 considera).
- Produto: B1_IRRF = Sim; B1_REDIRRF (redução, se houver).
- Regra de escolha: PF sem alíquota na natureza usa a tabela progressiva CFX011 (Configurador). Se IRRF Prog = Não, usa a alíquota da natureza.

Tabela progressiva (pageId 695202577): cadastrada em SIGACFG > Ambiente > Cadastros > Tabela IRRF. A página traz uma tabela de exemplo com faixas de até 1.903,98 a acima de 4.664,69 (informar 999999999,99 na última faixa). Valores de exemplo, não atualizar sem conferir a tabela vigente.

Parâmetros centrais (pageId 531009057): MV_ALIQIRF, MV_VLRETIR, MV_RATIRRF, MV_RNDIRRF, MV_VENCIRF e MV_VCTIRPF (vencimento do título), MV_VC11196 (vencimento pela Lei 11.196), MV_IRMP232, MV_AGLIMPJ (base de IR: 1 filial, 2 todas por CNPJ, 3 todas por raiz de CNPJ), MV_ACMIRRF, MV_ACMIRPF, MV_ACMIRPJ, MV_ACMIRCR (cumulatividade).

Armadilhas IRRF:
- CPF/CNPJ vazio no cadastro: o cálculo não acontece (pageId 695202577).
- Dedução simplificada (MP 1.171/2023, pageId 784226438): ativar com MV_FMP1171 (lógico) e MV_FVL1171 (valor). No fornecedor, o campo DKE_IRSIMP = 2 (Não) exclui o fornecedor. Ativar no início do mês. Com A2_CALCIRF = 2 (cálculo na baixa), a escolha da dedução acontece na baixa. Os exemplos da página usam tabela e valor de 2023 (dedução 528, dependente 189,59). Não usar como valor atual.
- Gross up na importação de serviço (pageId 646677931): A2_GROSSIR com opções 0 a 3. Opção 1 reajusta base do IRRF e PIS/COF importação (⚠️ pré-2027 nas bases de PIS/COF). Opção 2 inclui CIDE. Opção 3 altera o valor do serviço e da duplicata. Fórmula de base: valor / (1 - alíquota IR).

### 4.2 INSS (pageIds 697252452, 654102732)

Página 8 é rascunho. A regra está na página 89.

Parâmetros (pageId 697252452):
- MV_ACMINSS: cumulatividade pela emissão (1) ou vencimento (2).
- MV_LIMINSS: limite de retenção de INSS para PF.
- MV_VENCINS: vencimento do título de INSS (1 emissão, 2 vencimento real).
- MV_FORINSS: fornecedor padrão do título de INSS.
- MV_INSS: natureza do título de INSS.
- MV_VLRETIN: valor mínimo para dispensa de retenção.
- MV_INSIRF: abate INSS da base do IRRF no financeiro (1 abate, 2 não).
- MV_RNDINS: arredondamento (.T. arredonda, .F. trunca no título principal).
- MV_RATINSS: rateio por parcela (T) ou fica na primeira (F).
- MV_INSACPJ: acúmulo de INSS para PJ (1 acumula, 2 não).
- MV_MININSS: valor mínimo para reter no período.
- MV_COMIINS: INSS considerado no pagamento de comissão.

Cadastros (pageId 697252452): fornecedor, cliente e natureza com Calcula INSS = SIM; natureza com porcentagem (ex.: 11%) e ED_DEDINSS (dedução do título: 1 sim, 2 não); produto com Calcula INSS = SIM.

### 4.3 CSLL (pageIds 701693213, 697251410)

- A página 21 trata de rateio: MV_RATCSLL (rateia a CSLL nas parcelas ou fica na primeira).
- MV_RTIPESP: por posição, define o rateio de ISS, IRRF, INSS, CSLL, COF e PIS. Cada posição vale 0 (segue MV_RTIPFIN), 1 (rateia) ou 2 (primeira parcela).
- Alíquota de CSLL na retenção (órgão público, pageId 697251410): MV_TXCSLL (alíquota padrão, exemplo 1) e MV_TPALCSL (1 natureza; 2 produto, natureza ou parâmetro).
- Lacuna: o trecho lido não traz a regra de retenção de CSLL (Lei 10.833) em detalhe. Consultar o TDN específico antes de configurar.
- CSLL não é extinto em 2027. A regra de PIS/COFINS extintos não atinge a CSLL. Não confundir.

### 4.4 Órgão público (pageIds 697251410, 699814932, 662410820)

Retenção diferenciada de PIS/COF (Lei 9.718, art. 7º, pageId 697251410) ⚠️ pré-2027:
- Parâmetros: MV_A1M996 (campo do cliente que marca órgão público), MV_B1M996 (campo do produto), MV_TXPIS (0,65), MV_TXCOFIN (3), MV_TXCSLL (1), MV_TPALPIS, MV_TPALCOF, MV_TPALCSL.
- Campos: SA1 PIS/COF Org. Públicos (criar) e A1_ABATIMP (1 calculado; 2 efetua retenção; 3 não retém); SB1 campo equivalente; SE1 E1_SCORGP (alimentado pelo sistema).
- Controle: menu Miscelânea > Apurações > Tabela PIS/COFINS (MATA996A). Saldo inicial para o SPED PIS/COF.
- Exigência: integração SIGAFIS com SIGAFAT.

Desconto por isenção de DIFAL em venda a órgão público (pageId 699814932):
- SA1: tipo de pessoa (página usa A1_TPESSOA = "EP" no exemplo, mas o campo descrito é A1_PESSOA). Confirmar o nome no SX3990.
- TES: F4_AGREG = D, F4_ICM = Sim, F4_LFICM = Isento, F4_SITTRIB = 40, F4_MOTICMS = 8 (venda a órgão público), F4_DIFAL = 1.
- Uso: MATA460a (documento de saída). A planilha financeira não mostra DIFAL, que soma em D2_DESCICM.

Taxa de processamento de despesas públicas (PB, pageId 662410820):
- Aplica-se a MATA410, MATA460 e MATA521.
- Parâmetros do Configurador (CFGX017): MV_RNTPDP (arredondamento), MV_ALITPDP (1,5 por R$ 100 ou fração), MV_APTPDP (natureza TPDP).
- Cadastros: SA1 Calc. TPD = Sim; SB1 Calc. TPDP = Sim.
- Regras: não incide em pagamento inferior a R$ 100,00; limite de R$ 30.000,00; título a pagar sai três dias antes do título a receber, com validação de dias úteis.

---

## 5. Rotinas automáticas (ExecAuto)

Lista e papel (pageId 702350590):

| Rotina | Função | Campos obrigatórios (resumo) | pageId |
|---|---|---|---|
| MATA080 | Cadastro de TES (SF4) | F4_CODIGO, F4_TIPO, F4_CF, F4_DUPLIC, F4_ESTOQUE, F4_TEXTO | 706121236 |
| MATA089 | Cadastro de TES Inteligente (SFM) | FM_ID (obrigatório), FM_TIPO, FM_TE, FM_TS, FM_DESCR, FM_TIPOCLI | 539527505 |
| MATA920 | NF manual de saída | Cabeçalho: F2_TIPO, F2_FORMUL, F2_DOC, F2_SERIE, F2_EMISSAO, F2_CLIENTE, F2_LOJA, F2_ESPECIE, F2_COND. Item: D2_ITEM, D2_COD, D2_QUANT, D2_PRCVEN, D2_TOTAL, D2_TES (último campo do item) | 702352726 |
| MATA910 | NF de entrada | Cabeçalho: F1_TIPO, F1_DOC, F1_SERIE, F1_EMISSAO, F1_FORNECE, F1_LOJA, F1_ESPECIE. Item: D1_ITEM, D1_COD, D1_QUANT, D1_VUNIT, D1_TOTAL, D1_TES | 948262833 |
| MATA943 | Cadastro de código de serviço | CCQ_CODIGO | 706120248 |
| MATA916 | Impressão de RPS | Modelo RPS.DOT; RPS da SF3 | 765100213 |
| MATA930 | Reprocessamento de livros | 11 posições: data inicial/final; tipo (1 entrada, 2 saída, 3 ambos); NF, série, cliente/fornecedor e loja (inicial/final) | 691445494 |
| MATA540 | Exceção fiscal (F7_ISS etc.) | Campos da exceção | 706119891 |
| MATA103 | NF de entrada (recomendado pela TOTVS) | Mesmos padrões de MATA910 | 702350726 |
| FISA164 / FISA166 | Perfil tributário de participante / produto | Via MVC (FwLoadModel), não MSExecAuto | 788607214, 788614355 |

Esqueleto de ExecAuto da NF manual de saída (MATA920), sem impostos (cálculo automático). Exemplo curto escrito pelo estudo, não copiado do TDN:

```
Local aCab := {}, aItens := {}, aLin := {}
Private lMsErroAuto := .F.
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "FIS"
aAdd(aCab, {"F2_TIPO", "N", Nil})
aAdd(aCab, {"F2_FORMUL", "S", Nil})
aAdd(aCab, {"F2_DOC", "000123", Nil})
aAdd(aCab, {"F2_SERIE", "1", Nil})
aAdd(aCab, {"F2_EMISSAO", dDataBase, Nil})
aAdd(aCab, {"F2_CLIENTE", "000001", Nil})
aAdd(aCab, {"F2_LOJA", "01", Nil})
aAdd(aCab, {"F2_ESPECIE", "NFS", Nil})
aAdd(aCab, {"F2_COND", "001", Nil})
aAdd(aLin, {"D2_ITEM", "01", Nil})
aAdd(aLin, {"D2_COD", "SERV001", Nil})
aAdd(aLin, {"D2_QUANT", 1, Nil})
aAdd(aLin, {"D2_PRCVEN", 1000, Nil})
aAdd(aLin, {"D2_TOTAL", 1000, Nil})
aAdd(aLin, {"D2_TES", "501", Nil})   // TES por último no item
aAdd(aItens, aLin)
MSExecAuto({|x, y| MATA920(aCab, aItens)}, aCab, aItens, 3)   // 3 = inclusão (forma usada nos exemplos do TDN)
If lMsErroAuto
    MostraErro()
EndIf
RESET ENVIRONMENT
```

Notas do esqueleto: a assinatura de MATA920 varia nos exemplos do TDN (ver seção 7). Antes de usar, testar em ambiente de homologação. O código do cliente, o produto e a TES são ilustrativos. Usar dados fictícios, nunca dados de cliente.

Esqueleto de cadastro de TES Inteligente (MATA089), sem dados reais:

```
Local aCab := {}, cProxId := ""
Private lMsErroAuto := .F.
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "FIS"
cProxId := GetSXENum("SFM", "FM_ID")          // FM_ID não é automático no ExecAuto
aCab := { {"FM_ID", cProxId, Nil}, {"FM_TIPO", "01", Nil}, {"FM_TE", "001", Nil}, ;
          {"FM_TS", "501", Nil}, {"FM_DESCR", "REGRA TESTE", Nil}, {"FM_TIPOCLI", " ", Nil} }
MSExecAuto({|x, y| Mata089(x, y)}, aCab, 3)   // 3 = inclusão, 4 = alteração, 5 = exclusão
If lMsErroAuto
    MostraErro()
EndIf
RESET ENVIRONMENT
```

Esqueleto de código de serviço (MATA943):

```
Local aCab := {{"CCQ_CODIGO", "1234", Nil}}
Private lMsErroAuto := .F.
PREPARE ENVIRONMENT EMPRESA "99" FILIAL "01" MODULO "FIS"
MSExecAuto({|x, y| Mata943(x, y)}, aCab, 3)
If lMsErroAuto
    MostraErro()
EndIf
RESET ENVIRONMENT
```

Regras de ExecAuto fiscal (páginas 118, 116):
- Impostos automáticos: não informar nenhuma referência de imposto (alíquota, base, valor) no cabeçalho nem no item. Informar o TES no fim do item.
- Impostos manuais (integração): informar alíquotas, bases e valores. Ordem obrigatória no array: alíquotas, depois bases, depois valores. No cabeçalho, só base e valor (sem alíquota).

---

## 6. Itens de reforma (CBS/IBS/Configurador)

Localizados (pageIds 948262833, 702352726, 1032867171, 788607214, 788614355):
- Integração de tributos da reforma via ExecAuto (MATA910 e MATA920): gravação direta nas tabelas F2D (tributos) e CJ3 (escrituração). Exige ID Totvs de cada tributo no Configurador. Exemplos: 000060 = IBS estadual; 000021 = ICMS.
- Operandos de integração: a regra de Base, Alíquota e Cálculo do tributo precisa estar configurada. A escrituração usa a regra amarrada ao cálculo.
- Escrituração via ExecAuto (pageId 1032867171): exige regra de escrituração com Incidência = 8 no tributo. Campos esc_CST, esc_CCT, esc_vl_tributado, esc_vl_isento, esc_vl_outros, esc_vl_diferido, esc_pc_diferido, esc_pc_reducao_base, esc_base_original, esc_pc_reducao_aliq, esc_aliquota_original.
- JSON do tributo: id_tributo > base_valor, base_quantidade, base_um, aliquota, valor (obrigatórios). Para tributo legado, mais campos (mva, pauta, majoração, ded_dep etc.). Estrutura errada interrompe o processamento.
- Cadastro de perfil de participante (FISA164) e de produto (FISA166), com MV_FACAUTO (facilitador ao cadastrar cliente ou fornecedor). Pageids 788607214, 788614355.
- Pré-requisito declarado: Expedição contínua de dezembro/2025 e o pacote de atualização (UPDDISTR). Pageids 948262833, 702352726, 1032867171.

Menção a CBS: apenas uma vez no arquivo (pageId 1032867171). IBS: seis menções (pageIds 948262833, 702352726, 1032867171). Não há página de CBS/IBS detalhando alíquota, cClassTrib ou regra de cálculo.

Observação de RAD, cronograma e Configurador de cálculo: não aparecem neste arquivo. Consultar o estudo de reforma e o catálogo de operandos já existentes.

---

## 7. Armadilhas e cuidados

1. Escrituração no SF4 descontinuada: 12.1.2610 para clientes existentes e 12.1.2510 para novos. Para clientes novos em 2510, não configurar ISS, livro ou alíquota no TES. Usar FISA170. Pageids 705461460, 705460461, 699815459.
2. Rotina de parâmetros de ISS descontinuada em 31/10/2024. Conferir por Smartview. Pageid 701692625.
3. PIS/COFINS e PCC: extintos em 01/01/2027. Toda configuração de PIS/COF/PCC (pageIds 653144003, 642633714, 701693213, 701692033, 697254834–697250374, 697251410, 606079669, 662414801, 605019302) é pré-2027. Não propor nova configuração desse tributo para fatos de 2027 em diante.
4. FM_ID não é automático no ExecAuto. Usar GetSXENum antes de montar o array. Pageid 539527505.
5. TES Inteligente: FM_ORIGEM só funciona em saída e com lote. Sem MV_A410OPE, o tipo de operação não preenche o pedido. Pageid 977200188.
6. MV_FISCOPY replica TES e TES Inteligente para todas as filiais. Pageid 706118162.
7. Assinatura da MATA920 e MATA910 varia entre exemplos do TDN. Testar antes de usar em produção. Pageids 948262833, 702352726.
8. Posição do TES no item: a página 116 diz "penúltima posição" no bloco automático, e a página 118 diz "última posição". Os dois exemplos colocam o TES como último elemento do item. Validar em homologação.
9. RPS (MATA916): a página indica SA2 para o cliente destinatário. Cliente é SA1. Confirmar antes de usar o modelo. Pageid 765100213.
10. Dedução simplificada do IRRF: a cumulatividade é recalculada a cada NF. Ativar no início do mês. Pageid 784226438.
11. Tabelas de IRRF usadas como exemplo (pageIds 784226438 e 695202577) têm valores de 2023 e diferem entre si. Usar a tabela vigente cadastrada no Configurador (CFX011). Não copiar valores dos exemplos.
12. IRRF sem CPF/CNPJ no cadastro: não calcula. Pageid 695202577.
13. Arredondamento de IRRF: MV_RNDIRRF (título) e MV_RNDIRF (itens) são parâmetros diferentes. Pageid 697254959.
14. ISS ABNT: MV_IBGE886 só vale para saída. O ajuste de centavo no último item só em pedido ou faturamento. Pageid 699814402.
15. MV_PRETISS: nome do limite aparece com dois nomes (MV_MRETISS e MV_VRETISS). Confirmar no dicionário. Pageid 701692625.
16. ORGPUB: o exemplo usa A1_TPESSOA = "EP" e o campo descrito é A1_PESSOA. Confirmar o campo certo. Pageid 699814932.
17. Gross up de importação de serviço muda o valor do documento (opção 3). Pageid 646677931.
18. Cópia de TES não copia tabelas filhas (SPED, reflexos). Pageid 705461414.
19. Escrituração via ExecAuto (CJ3) exige regra com Incidência = 8. Sem isso, o esc_* é ignorado. Pageid 1032867171.
20. Pacote da reforma (Expedição de dezembro/2025): confirmar aplicação antes de testar integração F2D/CJ3. Pageids 948262833, 702352726, 1032867171.

---

## 8. Pendências de leitura

- Não lidos por inteiro (fora do escopo pedido): ICMS, ICMS-ST, IPI, fundos e demais páginas listadas no catálogo. Resumidos só pelo título.
- Páginas sem conteúdo publicado: rascunhos 2, 6, 8, 11, 43, 110 e 137; vazias ou só índice 1, 3, 4 e 14. Ler quando o TDN publicar.
- Página 153 (ZFM Suframa, 28 mil caracteres): lida só no catálogo.
- Página 34 (frete autônomo, 9 mil caracteres): lida até a parte de TES; o restante trata de cálculo de ICMS.
- Para NFS-e e DPS/NFSe nacional, não há página neste arquivo. Ver outros arquivos do TDN fiscal.
- Para a ordem exata de prioridade da TES Inteligente (MV_OTIFOR), não há descrição no trecho lido.
