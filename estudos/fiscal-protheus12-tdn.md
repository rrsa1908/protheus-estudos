# Livros Fiscais (SIGAFIS) do Protheus 12 em empresa de serviços

> Estudo integral da área **"Fiscal - Protheus 12"** do TDN, a partir do modelo `estudos/modelos/manual-consultor-modelo.md`.
> Fonte: https://tdn.totvs.com/display/PROT/Fiscal+-+Protheus+12 (pageId 270093968) e **toda a árvore abaixo dela**, lida em 23/12/2026.
> Sem dados reais de cliente. Os números entre colchetes são pageIds do TDN.

| Controle | |
|---|---|
| Versão | 1.0 – 2026-12-23 |
| Autor / revisor | Claude (leitura e síntese) / Robson |
| Release / expedição | 12.1.2510, Expedição Contínua Backoffice até o corte de 07/12/2026 |
| **Status de validação** | [x] Só documentação (TDN) · [ ] Validado no ambiente local · [ ] Validado em cliente |
| Tema / etapa do método | o2c e reforma › Parametrização e Testes (`metodo/catalogo.json`) |
| Estudos ligados | `faturamento-protheus12-tdn.md`, `configurador-tributos-reforma.md`, `configurador-tdn-p12-temas.md`, `configurador-tributos-formulas.md`, `configurador-operandos-catalogo.md`, `obrigacoes-fiscais-implantacao.md`, `taf-como-funciona.md`, `compras-governamentais-ibs-cbs-2027.md` |
| Catálogos detalhados | `estudos/fiscal-tdn/01` a `07` (ver §13) |

> ⚠️ **Regra fixa da reforma:** PIS e COFINS estão extintos a partir de 01/01/2027; a CBS os substitui. O TDN do Fiscal ainda traz dezenas de parâmetros, PEs, consultas e a EFD Contribuições inteira para PIS/COFINS. Neste estudo eles aparecem só como **⚠️ pré-2027**: valem para fatos até 31/12/2026, retificações e fechamento. Em 2027, as retenções federais que sobram são **IRRF, INSS e CSLL**. A CSLL não é extinta.

> ⚠️ **Nada conferido no dicionário.** O SQL Server local estava parado. Os nomes de parâmetro e de campo vêm do TDN, que às vezes grafa o mesmo nome de dois jeitos (§8.5). Confira no `SX6990`/`SX3990` antes de configurar.

---

## 0. O que foi lido (mapa da fonte)

A árvore tem **1.517 páginas**. Todas foram lidas, uma por vez, pelo Chrome do notebook 1, sem bloqueio do TDN.

| Resultado da leitura | Páginas |
|---|---|
| Com conteúdo | 1.362 |
| Rascunho ("não tem versão publicada") | 101 |
| Vazias (só título ou índice) | 54 |

| Seção | Páginas | Tamanho | Catálogo |
|---|---|---|---|
| Menu do Módulo | 630 | 6,0 MB | Atualizações em `03`, Miscelânea em `04`, Consultas e Relatórios em `05` |
| Banco de Conhecimento | 237 | 0,6 MB | `06` |
| Pontos de Entrada | 224 | 0,7 MB | `06` |
| Configurações (TES, ISS, IRRF, INSS, órgão público, ExecAuto) | 175 | 0,9 MB | `02` |
| Localizaciones (outros países) | 128 | 1,2 MB | `07` |
| Especificação de Requisitos | 50 | 0,4 MB | `05` |
| FAQ | 36 | 77 KB | `01` |
| Raiz (visão do módulo e 1.164 parâmetros MV_) | 1 | 0,25 MB | `01` |
| SmartView, Funções, Ciclo de Vida, Integrações, Expedição Contínua, TOTVS News, Conceitos | 37 | 0,8 MB | `01` e `05` |

**O que o TDN do Fiscal cobre e o do Faturamento não cobria:**
- TES (MATA080) e TES Inteligente (MATA089) em detalhe;
- ISS completo: parâmetros, cadastros por município, apuração (MATA954), declarações municipais (MATA950);
- retenções de IRRF, INSS e CSLL e o caso de órgão público;
- ExecAuto de documento fiscal (MATA910/MATA920);
- as páginas do Configurador que ficaram pendentes em 22/12: IndOp, Mensagens, IPM e compra governamental.

**Lacunas que continuam (nem Faturamento nem Fiscal têm):**
- NFS-e padrão nacional, DPS e transmissão TSS/TOTVS Transmite. Só há leiautes municipais antigos de RPS.
- EFD-Reinf e DIRF como obrigação (ficam no TAF; ver `taf-como-funciona.md`).
- Apuração de CBS/IBS e apuração assistida: só aparece o pacote de dicionário 016644 (§5.6).
- Listas de rotinas descontinuadas em 2024 e em 12/2026: as páginas estão em rascunho [841682166, 1063922688].
- Localizaciones não tem nada do Brasil [`07`].

---

## 1. Visão geral

O SIGAFIS registra os documentos de entrada e saída, calcula os impostos e gera livros, apurações e arquivos das obrigações [270093968].

| Etapa | Rotina principal | Grava |
|---|---|---|
| Documento | MATA103 / MATA910 (entrada), MATA410 → MATA460A (saída por pedido), MATA920 (saída manual) | SF1/SD1, SF2/SD2 |
| Cálculo | MATXFIS (legado, pela TES) + Configurador FISA170 (tributos genéricos) | F2D (valor do Configurador), CD2 |
| Livro | gravado com o documento; MATA930 reprocessa | SF3 (documento), SFT (item), CJ3 (escrituração do Configurador) |
| Retenções | natureza + cliente/fornecedor (legado) ou regra financeira do Configurador | SE1/SE2, SFE |
| Apuração | MATA954 (ISS), FISA300 (ISS Bloco B, DF), MATA953 (ICMS), FISA001 (PIS/COFINS ⚠️ pré-2027), FISA153 (Simples) | CDH, CDA, F1N... |
| Obrigações | MATA950 (declarações municipais por `.INI`), SPEDFISCAL, FISA008 (⚠️ pré-2027) | arquivos |
| Conferência | Smart View FISSV002 (ISS), FISSV022 (Configurador), FISR080/FISR070 (retenções) | — |

```mermaid
flowchart LR
  P[Pedido MATA410] --> NF[Documento de saída MATA460A]
  TES[TES / TES Inteligente] --> NF
  CFG[Configurador FISA170] --> NF
  NF --> LIV[Livro SF3/SFT + CJ3]
  NF --> FIN[Títulos e retenções SE1]
  LIV --> APU[Apuração ISS MATA954]
  APU --> GUIA[Título e guia da prefeitura]
  LIV --> DEC[Declaração municipal MATA950]
  LIV --> SV[Smart View FISSV002 / FISSV022]
```

**Mudança de fundo:** o Configurador substitui a TES no cálculo, na escrituração e na apuração. A TES fica para a integração com estoque, financeiro e ativo [923184811, 1076455560].
- **Campos de escrituração do SF4:** saem a partir da 12.1.2610. Para **clientes novos já na 12.1.2510**, já saíram [705461460, 705460461, 640907320].
- **Convivência TES + rotinas legadas:** prevista até a 12.1.2710 [1076455560].
- **Novas evoluções tributárias:** vão só para o Configurador [923184811].
- **Retenções:** as que hoje ficam na natureza financeira passam para o Configurador. A migração não é automática [923184811].

---

## 2. Pré-requisitos

1. **Release e expedição:**
   - 12.1.2510 com o pacote Backoffice da Expedição Contínua com corte em **07/12/2026 ou posterior** [525823851]. As correções de base de CBS/IBS de novembro e dezembro de 2026 só vêm com ele (§8.2).
   - Pacotes de dicionário da reforma aplicados por UPDDISTR (§5.6).
2. **Município da empresa e prestação:** `MV_CIDADE`, `MV_ESTADO`, `MV_ENDSERV` e os campos de município de prestação `MV_CDCRICL`/`MV_CDCRIFO`/`MV_CDSCHPR`/`MV_CDSCHTO` [270093968].
3. **Cadastros de ISS:**
   - Município: FISA010 (CC2).
   - Alíquota por município e serviço: FISA052 (CE1).
   - Código de serviço de 9 posições: MATA943 (CCQ) [642630535].
   - Relacionamento de código municipal × LC 116: MATA963 (CDN).
   - Bitributação/CPOM: FISA090 (CLI).
4. **Produto de serviço:**
   - Tipo SV, com `B1_CODISS`, `B1_ALIQISS` e `B1_MEPLES` (local onde o ISS é devido) [654295834].
   - NBS, quando o cadastro existir [1032866219].
5. **Menus que faltam no padrão:** várias rotinas pedem inclusão pelo Configurador (CFGX013): FISA300, FISA305/306/307/311, FISA318 e relatórios da Listagem de Conferência. No ambiente local, mexer em menu ou dicionário só com pedido do Robson.
6. **Smart View configurado:** é o único substituto dos livros de ISS descontinuados (§5.5). Exige Lib Label 20230918 ou superior, dicionário atualizado e o serviço no ar [790641437].

**Consulta só leitura para conferir os parâmetros-chave** (rodar com `-v SUF=990 FIL=01`; nada é alterado):

```sql
SELECT X6_FIL, X6_VAR, X6_TIPO, X6_CONTEUD, X6_DESCRIC
FROM SX6$(SUF)
WHERE D_E_L_E_T_ = ' '
  AND (X6_FIL = '$(FIL)' OR X6_FIL = '  ')
  AND X6_VAR IN ('MV_ISSXMUN','MV_FPADISS','MV_ALIQISS','MV_TXISS','MV_CODISS','MV_INCISS','MV_ISSRETD',
                 'MV_ISSST','MV_F3RECIS','MV_TPNFISS','MV_DESCISS','MV_TPABISS','MV_MRETISS','MV_DEDISS',
                 'MV_FMINISS','MV_VRETISS','MV_ISSZERO','MV_RNDISS','MV_TRNDISS','MV_IBGE886','MV_ISSVENC',
                 'MV_DIAISS','MV_ISSAJU','MV_EMIENT','MV_VSEMENT','MV_VAL912','MV_NFEQUEB','MV_NFESERV',
                 'MV_ENDSERV','MV_CIDADE','MV_ESTADO','MV_CODREG','MV_OPTSIMP','MV_DATAFIS',
                 'MV_A410OPE','MV_OTIFOR','MV_FISCOPY','MV_ORILOTE',
                 'MV_ALIQIRF','MV_VLRETIR','MV_RNDIRRF','MV_RNDIRF','MV_AGLIMPJ','MV_ACMIRPJ',
                 'MV_ACMINSS','MV_VLRETIN','MV_MININSS','MV_INSACPJ','MV_RNDINS','MV_RATINSS','MV_INSIRF',
                 'MV_TXCSLL','MV_TPALCSL','MV_RATCSLL','MV_RTIPESP','MV_RTIPFIN','MV_BR10925',
                 'MV_PRETISS','MV_DESPICO','MV_FACAUTO')
ORDER BY X6_VAR, X6_FIL;
```

---

## 3. Decisões antes de começar

| Decisão | Opções | O que considerar | Fonte |
|---|---|---|---|
| Onde fica a regra de cada tributo | TES (legado) × Configurador | Cliente novo na 2510: escrituração **só** no FISA170. Cliente existente: migrar antes da 2610. Nunca o mesmo tributo nos dois, senão soma em dobro. | [705461460, 1018568875] |
| Onde fica a retenção | Natureza/cliente (legado) × regra financeira do Configurador | Ao migrar, a natureza deixa de reter. Cadastrar a regra antes da virada. | [923184811] |
| Local de incidência do ISS | `B1_MEPLES` = 1 (estabelecimento, padrão) ou 2 (local da execução) | No pedido, vale o produto do **primeiro item** para o pedido inteiro. Não misturar EP e LES no mesmo pedido. | [654295834] |
| Retenção de ISS: livro ou cadastro | `MV_F3RECIS` = T (livro) ou F (`A1/A2_RECISS`) | Use T se o pedido decide a retenção. Errado, a declaração diverge do livro. | `04` §2.1 |
| Alíquota de ISS por município | `MV_ISSXMUN` = .T. + CE1, ou alíquota única | Sem CE1, todo município sai com a mesma alíquota. | [243649898] |
| Prefeitura (fornecedor) do título de ISS | `C5_FORNISS` → `CE1_FORISS` → `MV_FPADISS` | Sem fornecedor, a apuração não gera título. | [654295834] |
| Momento da retenção de ISS em compras | `MV_MRETISS` 1 (emissão) / 2 (baixa) | Muda a competência da declaração de tomados. | `01` §3 |
| ISS zerado em isento/imune | `MV_ISSZERO` por filial | Exclusivo só onde a prefeitura rejeita XML sem alíquota (E165/E512). | [240292598] |
| Arredondamento | `MV_IBGE886` + `MV_RNDISS` (ABNT, ISS.NET) | Só saída. O centavo cai no último item só por pedido/faturamento. | [699814402] |
| Aglutinar filiais na declaração | "Seleciona filiais / Aglutina" na MATA950 | Só mesmo CNPJ e IM, em DbAccess, com aval jurídico. | `04` §2.1 |
| Rateio de retenções por parcela | `MV_RTIPESP` (posições ISS, IRRF, INSS, CSLL, COF, PIS) / `MV_RTIPFIN` | Mesma decisão do Faturamento (`faturamento-protheus12-tdn.md` §3). | [701693213] |
| TES Inteligente | usar × não usar | Útil para reduzir TES na integração. `MT089CD` desliga o desempate padrão. | [539527505, 702350420] |

---

## 4. Passo a passo – serviço prestado até o ISS apurado

| # | Ação | Onde (rotina) | Resultado esperado | Fonte |
|---|---|---|---|---|
| 1 | Conferir parâmetros (§2) e município da empresa | SX6 (só leitura) | Valores registrados no plano | — |
| 2 | Cadastrar município, deduções e dia de recolhimento | FISA010 (CC2) | Município com regra de ISS | [654295834] |
| 3 | Cadastrar alíquota por município e serviço, retenção e prefeitura | FISA052 (CE1: `CE1_RETISS`, `CE1_RMUISS`, `CE1_FORISS`) | Alíquota certa por município | [654295834] |
| 4 | Cadastrar o código de serviço (9 posições) e o de-para com a LC 116 | MATA943 (CCQ) e MATA963 (CDN, `CDN_CODLST` sem ponto) | Código válido para NFS-e, Bloco B e IPM | [642630535, 238035285] |
| 5 | Ajustar a validação de `B1_CODISS`/`CIO_CODIGO` | Configurador (dicionário) — só com pedido | `Vazio() .Or. ExistCpo('CCQ')` | `03` §5 item 15 |
| 6 | Produto tipo SV: `B1_CODISS`, `B1_ALIQISS`, `B1_MEPLES` | MATA010 | Produto pronto | [765100213] |
| 7 | Regra do ISS no Configurador (cliente novo) ou na TES (existente): Calcula ISS, `F4_ISSST`, `F4_BASEISS`, `F4_DESCISS`, `F4_DESCOND`, `F4_DUPLIC = S` | FISA170 / MATA080 | Cálculo e livro do ISS | [701692625, 705461460, 706119992] |
| 8 | Natureza (`ED_CALCISS`, retenções) e cliente (`A1_RECISS`, `A1_RECIRRF`...) | FINA010 / MATA030 | Retenções certas | [6076798, 531009057] |
| 9 | Emitir: pedido → planilha financeira (Outras Ações) → documento de saída | MATA410 → MATA460A | NF, SF3/SFT, títulos | regra do Robson |
| 10 | Conferir livro, ISS e tributos do Configurador | FISSV002 (ISS), FISSV022 (Configurador), FISSV001 (RPS) | Base, alíquota, retido × devido batem | [79184123, 821584784] |
| 11 | Apurar o ISS do mês por município | MATA954 | Título e guia por prefeitura | [654295834] |
| 12 | Gerar a declaração municipal | MATA950 com o `.INI` do município em `\SYSTEM` | Arquivo para o portal da prefeitura | `04` §2.1 |
| 13 | Contabilizar a apuração | LP 750 (apuração) / 751 (estorno) | Lançamento contábil | [642633714] |

---

## 5. Passo a passo – casos especiais

### 5.1 TES e TES Inteligente (o que o TDN do Faturamento não tinha)

**Campos da TES que mandam no serviço** [539527505 e catálogo `02` §2.1]:
- `F4_TIPO`, `F4_CF`, `F4_DUPLIC`, `F4_ESTOQUE = N`, livro (`F4_LFICM`/`F4_LFISS`).
- `F4_ISSST`: isento, imune ou exigibilidade suspensa.
- `F4_BASEISS`: redução da base do ISS.
- `F4_DESCISS`: desconto incondicional antes da redução.
- `F4_DESCOND = Sim`: o desconto condicional não sai da base. Exemplo do TDN: serviço 1.000 com desconto 10 dá base 1.000 com Sim e 990 com Não [706119992].
- `F4_AGREG = D`: deduz o ISS do valor contábil [705461928].

**TES Inteligente (SFM, MATA089)** [539527505, 655875313, 977200188, 706118162]:
- A função `MaTesInt` procura na SFM a linha que bate com tipo de operação, cliente/fornecedor, produto, tipo de cliente, UF e origem. Campo vazio vale para todos.
- A ordem de prioridade vem de `MV_OTIFOR`. O TDN não diz o que significa cada posição: testar.
- `MV_A410OPE = .T.` é obrigatório para o pedido de venda pedir o tipo de operação.
- `FM_ID` **não é automático** no ExecAuto: usar `GetSXENum("SFM","FM_ID")`.
- `MV_FISCOPY = "SF4/SFM"` replica TES e TES Inteligente para **todas** as filiais na inclusão. Gera log em `\SYSTEM\FISCOPY`. Não copia as tabelas filhas.
- A cópia de TES (Ações Relacionadas) também não copia ajustes SPED nem reflexos [705461414].

### 5.2 ISS fora do município (CPOM) e Bloco B

- **CPOM** [700503492, 700501291]:
  - Usa a tabela CLI (FISA090) e `CC2_CPOM`. O imposto aparece como "ISS-CPM" na entrada (MATA103) e no pedido.
  - Tomador: retém e abate do título do fornecedor. Prestador sem cadastro: o sistema destaca o segundo ISS.
  - Confirmar com o fiscal do cliente se a retenção por falta de cadastro ainda se aplica no município.
- **Bloco B da EFD ICMS/IPI** (só DF) [500292737, 238035285]:
  - Apurar antes na FISA300.
  - Só aceita código de serviço da LC 116 (de-para na MATA963).
  - ISS retido de serviço tomado entra no mês do **pagamento**. ISS retido de serviço prestado entra no mês da **emissão**.
- **Instituições financeiras (COSIF):** FISA093, tabela CLL [500292737].

### 5.3 Retenções (IRRF, INSS, CSLL) e órgão público

- **IRRF** [531009057, 695202577, 784226438]:
  - Liga por natureza (`ED_CALCIRF`, `ED_PERCIRF`), cliente (`A1_RECIRRF`), fornecedor (`A2_CALCIRF`) e produto (`B1_IRRF`).
  - Sem CPF/CNPJ no cadastro, não calcula.
  - Pessoa física sem alíquota na natureza usa a tabela progressiva (SIGACFG > Tabela IRRF). Os valores de exemplo do TDN são de 2023: usar a tabela vigente. O pacote 016581 trouxe as faixas do IRPF 2026.
  - `MV_RNDIRRF` arredonda no título e `MV_RNDIRF` nos itens. Para o total bater: `MV_RNDIRF = .F.` e `MV_RNDIRRF = .T.` [697254959].
- **INSS** [697252452]:
  - Cumulatividade `MV_ACMINSS`, mínimo `MV_VLRETIN`/`MV_MININSS`, acúmulo de pessoa jurídica `MV_INSACPJ`, abatimento na base do IRRF `MV_INSIRF`.
  - INSS com teto mensal no Configurador [1136718749]: duas bases pelo menor valor e `I:BC_INSS_OUTROS_ITENS`. É método novo, que substitui o `O:VAL_MANUAL_MAX` [1131813911]. Os dois não se misturam na mesma regra.
  - A correção de 07/08/2026 fez a retenção de INSS respeitar a regra de limitação.
- **CSLL** [697251410, 701693213]:
  - Alíquota `MV_TXCSLL`, origem `MV_TPALCSL`, rateio `MV_RATCSLL`.
  - Continua em 2027.
  - O TDN não detalha a regra de retenção da Lei 10.833: seguir o estudo do Configurador e `configurador-retencao-acumulado-x-documento.md`.
- **Órgão público:**
  - Retenção diferenciada de PIS/COFINS (Lei 9.718, art. 7º; MATA996A, `MV_A1M996`) [697251410]: ⚠️ pré-2027.
  - Taxa de processamento de despesas públicas (`MV_ALITPDP`, `MV_APTPDP`; pedido, faturamento e exclusão) [662410820].
  - Compra governamental com IBS/CBS: checklist da FAQ [1139409284] e `compras-governamentais-ibs-cbs-2027.md`:
    - redução de 100% nas regras de alíquota;
    - cClassTrib 200010 na escrituração;
    - Ente Governo no cliente;
    - Oper.Governo no pedido;
    - `gTribCompraGov` no XML.

### 5.4 Configurador: o que o TDN do Fiscal acrescenta aos nossos estudos

| Novidade | O que é | Fonte |
|---|---|---|
| **Carga automática IBS/CBS 2027** | Botão no FISA170 (Regra de Cálculo – Documentos Fiscais) que carrega as regras com vigência 01/01/2027, inclusive IBS municipal. Conferir a base da carga contra `configurador-tributos-formulas.md` antes de aceitar. | [1159176904] |
| **IndOp** (pendência de 22/12) | Tabela CI1, importada da tabela oficial (NT SE/CGNFS-e 004/2025), para IBS/CBS na NFS-e. Na 2510 exige UPDDISTR do pacote diferencial (016269) e lib com MVC em TLPP. | [1016684365] |
| **Mensagens no documento** (pendência de 22/12) | FISA178; tabelas CK6 a CKC, CJ8, CJL; `F2B_MSGCOD`, `CJ2_MSGCOD`. Leva texto legal à NF e à EFD. | [1013641171, 980981136] |
| **IPM** (pendência de 22/12) | FISA094 (tabela CLN) + regra de apuração; gera o registro 1400 por município. Pouco uso em serviço puro. | [979039175, 640901474] |
| **Código de serviço por perfil de operação** | Tabela genérica 60 e aba "Código de Serviço" do perfil; `CIO_CODIGO` com consulta CCQ. Correção de 22/10/2026 na consulta padrão CCQ. | [883676152] |
| **NBS** | Cadastro da Nomenclatura Brasileira de Serviços (SIGACFG). O TDN dá só o caminho. | [1032866219] |
| **Tributos da TES lidos pelo Configurador** | `O:BASE_ISS` / `O:ALIQ_ISS` em "11 – Fórmula Manual" recebem o valor já calculado pela TES. | [1150166001] |
| **Operandos de integração** | Só com tributo que tem ID TOTVS; não compõem outro cálculo; a "Incidência da Integração" da regra prevalece sobre o JSON. | [932351237, 1003474381] |
| **Complemento de ICMS com IBS/CBS** | IBSEST, IBSMUN e CBSFED zerados, cClassTrib 410029, CST 410. | [1051250400] |
| **Dependência circular** | Base de A que depende de B que depende de A dá erro. ICMS com IBS/CBS na base só com memória de cálculo oficial da UF. | [673784037, 1122647350] |
| **Contabilização dos tributos genéricos** | LP 767 (inclusão) e 768 (estorno). O valor vem da F2D via `D1_IDTRIB`/`D2_IDTRIB`. Conferir no CT5 local. | [673784037] |
| **Classes de leitura** | `TCIProcessing` (o que está sendo calculado), `TCIWritten` (o que está gravado em F2D/CJ3), `TCAdditionalData` (dados adicionais). Usar em customização no lugar de ler SF3/SF4. | [825302215, 827297874, 948255132] |
| **Classificação Tributária by Systax** | Produto de terceiro. **Não atende serviço** nem IBS/CBS ainda; só produção; exige `MULTIPROTOCOLPORT=1` no `appserver.ini`. Não se aplica. | [727362166] |

Operandos: o TDN tem 102 páginas de operando, todas já no `configurador-operandos-catalogo.md`. Nenhum operando novo.

### 5.5 Livros e conferência de ISS sem os relatórios antigos

- **Descontinuados desde 31/10/2024:**
  - MATR914 (livro de ISS modelo 3) [662405807];
  - MATR990 (modelo 51, SP) [697256146];
  - FISR021 (extrato de retenções de ISS) [691464889];
  - a rotina de parâmetros de ISS [701692625].
  - Ainda rodam, mas sem manutenção.
- **Substituto: Smart View FISSV002** (SF3 + SFT) [79184123]. Não é de-para: confirmar se atende a exigência do município.
- **`MV_EMIENT` tem dois sentidos no TDN:** .T. = data de entrada no FISSV002 [773514948] e .T. = emissão no FISR021 [691464889]. Testar antes de fechar o mês. Houve correção em 24/06/2026: a consulta filtrava só por `F3_ENTRADA`.
- **Retenções:**
  - FISR080 (faturamento) mostra IRRF, INSS e CSLL **só com o título totalmente baixado** [552567579]. Não usar como única conciliação.
  - FISR070 cobre as entradas [697256054].
- **Configurador:** FISSV022 é a conferência de tributos (F2B, F2D, CJ2, SFT) [821584784]. A lista publicada não mostra cClassTrib: conferir na CJ3.
- **TIT – Inteligência Tributária (FISA318, licença 4284)** [919061294]:
  - Painel de ISS retido × devido por município, retenções e simulação da reforma.
  - Não apura. O simulador assume CBS 9,3% e IBS 18,7%: ajustar antes de mostrar ao cliente.

### 5.6 Atualização para 2027 (pacotes e correções)

| Pacote de dicionário | Conteúdo | Fonte |
|---|---|---|
| 018104 | Tabela cClassTrib IT 2025.002 v1.70 (estrutura + importação) | [527848712] |
| 018095 | NT 2026.008 v1.00 (valor líquido) | [527848712] |
| 017864 | Campo F2Q NSUFRA (ZFM) | [527848712] |
| 017493 | Classificação tributária para a reforma | [527848712] |
| 017430 | Ente governamental: % de redução e dado adicional | [527848712] |
| 017427 | Operando de integração via ExecAuto | [527848712] |
| 017513 | NFS-e sem destaque do IRRF no XML único | [527848712] |
| 016644 | Apuração da CBS – dicionário | [527848712] |
| 016342 | `F28_REDALI`, `CJ3_PREDAL`, `CJ3_ALIQOR` | [527848712] |
| 016326 | Controle de liberação das tags NT 2025.002 v1.30 | [527848712] |
| 016269 | IndOp no FISA170 | [527848712] |
| 016239 | Tabela de crédito presumido da reforma | [527848712] |

**Correções de fonte que mudam o resultado de serviços** (Expedição Contínua, corte 07/12/2026) [525823851]:

| Data | O que corrigiu | Issue |
|---|---|---|
| 04/12/2026 | IBS/CBS em **duplicidade na base do ISS** | DSERFISE-22510 |
| 04/12/2026 | ExecAuto da MATA103 não integrava CBS/IBS via JSON | DSERFISE-20202 |
| 03/12/2026 | Simples Nacional com recolhimento de CBS/IBS | DSERFISE-21087 |
| 27/11/2026 | IBS/CBS somando na **base da CSLL** no modelo híbrido | DSERFISE-22111 |
| 24/11/2026 | TES sem livro gravando SFT/SF3 quando há IBS/CBS | DSERFISE-20830 |
| 17/11/2026 | IBS/CBS somando na **base do IRRF** no modelo híbrido | DSERFISE-21556 |
| 18/08/2026 | ISS calculado pelo FISA170 descontando da base da CSLL retida pelo legado | DSERFISE-14392 |
| 07/08/2026 | Retenção de INSS ignorava a regra de limitação do Configurador | DSERFISE-17503 |
| 07/08/2026 | Operando de integração com IBS/CBS: base incorreta (rejeição 1026) | DSERFISE-18088 |
| 10/09/2026 | IBS/CBS apagados ao informar natureza na entrada | DSERFISE-18819 |
| 20/02/2026 | IRRF de autônomo no Configurador | DSERFIS4-3208 |

> **Uso prático:** quando um cliente com expedição anterior a 07/12/2026 mostrar base de CSLL, IRRF ou ISS diferente do esperado com IBS/CBS, conferir primeiro a data do RPO. Pode ser bug corrigido, não erro de regra.

**SPED Fiscal leiaute 021 (2027)** [652398035]:
- `VL_DOC` de C100/C500/D100/D700/D750 passa a somar IBS, CBS e IS. `VL_OPR` e `VL_CONT_IPI` não somam.
- O indicador de benefício (`CJA_INDBEN`, `CJW_INDBEN`, `CDA_INDBEN`) depende da expedição de 15/12/2026. Sem ele, o sistema não avisa e o PVA rejeita.
- A atualização da EFD 2026 é a issue DJOBRIG-1442. O layout 2027 é a DJOBRIG-2942 [1120113066].

### 5.7 Integração e ExecAuto fiscal

- **MATA910 / MATA920** [948262833, 702352726]:
  - Impostos automáticos: não mandar nenhuma referência de imposto e pôr a TES no fim do item.
  - Impostos manuais: ordem alíquota → base → valor.
  - Os exemplos do TDN divergem na posição da TES e na assinatura do `MSExecAuto`: testar em homologação.
  - **Não usar NF manual para testar regra:** teste sempre por pedido (regra do Robson).
- **Tributos da reforma via ExecAuto:**
  - O JSON por item tem `id_tributo` > `base_valor`, `aliquota`, `valor`. Grava F2D e CJ3.
  - A escrituração exige regra com **Incidência = 8** [1032867171].
  - `TaxOperandIntegrator` exige todas as propriedades, mesmo zeradas [1003474381, 1008231251].
- **API SalesTaxes:** simula tributos do pedido. O detalhe de `tributos_genericos` depende de um fonte previsto para a expedição de dezembro de 2026: conferir o RPO [1156011743].
- **MATA916** imprime o RPS (modelo `RPS.DOT`). A página indica SA2 para o cliente; o correto é SA1 [765100213].
- **Funções de cálculo:** `MaFisIni`, `MaFisIniLoad`, `MaFisRef`, `MaFisRet` (`NF_TRIBGEN`/`IT_TRIBGEN` para tributos do Configurador), `MaAvalTes` [605868324, 605867908].

---

## 6. Resultado esperado (exemplo numérico)

Exemplo fictício, só para conferir o raciocínio. Os percentuais não são recomendação; a alíquota de ISS de cada filial sai do movimento do ambiente.

**Serviço de R$ 10.000,00 prestado em 2027 a pessoa jurídica.** ISS de 2% retido pelo tomador (`A1_RECISS` = S). IRRF de 1,5% e CSLL de 1% retidos. Sem PIS/COFINS (extintos).

| Item | Cálculo | Valor (R$) |
|---|---|---|
| Valor do serviço | — | 10.000,00 |
| ISS (2%) – retido pelo tomador | 10.000 × 2% | 200,00 |
| IRRF (1,5%) | 10.000 × 1,5% | 150,00 |
| CSLL (1%) | 10.000 × 1% | 100,00 |
| **Líquido a receber** | 10.000 − 200 − 150 − 100 | **9.550,00** |

O que conferir:
- **FISSV002:** ISS na coluna de retido. `F3_RECISS` = 1 na saída; na entrada o retido é 2 [238035285].
- **Apuração MATA954:** esse ISS **não** gera título a pagar pelo prestador, porque o tomador recolhe.
- **Títulos:** SE1 com os abatimentos de IRRF e CSLL. No FISR080, eles só aparecem depois da baixa total [552567579].
- **Com IBS/CBS no documento:** as bases de ISS, IRRF e CSLL continuam em 10.000,00. Se aparecerem maiores, é o bug corrigido em novembro e dezembro de 2026 (§5.6).

**Variante de desconto (TDN [706119992]):** serviço de 1.000,00 com desconto condicional de 10,00.
- Com `F4_DESCOND` = Sim, a base do ISS é 1.000,00.
- Com Não, a base é 990,00.

---

## 7. Evidências do teste

Testes para o ambiente local. Eles gravam dados, então **só rodam com pedido do Robson**. As consultas são só de leitura.

| ID | Cenário | Como provar |
|---|---|---|
| FS01 | ISS por município: dois pedidos para clientes em municípios diferentes, com CE1 | `SFT990`: `FT_ALIQICM`/`FT_VALICM` de ISS por município; FISSV002 |
| FS02 | ISS retido pelo tomador (`A1_RECISS` = S) | `F3_RECISS`, título sem ISS a pagar na MATA954 |
| FS03 | `B1_MEPLES` = 2 (local da execução) com `C5_MUNPRES` | Município da apuração = município da execução |
| FS04 | ISS isento com `MV_ISSZERO` | SF3 com ISS zero e alíquota gravada |
| FS05 | Arredondamento ABNT (`MV_IBGE886`) com três itens | Diferença de 0,01 no último item |
| FS06 | IRRF + CSLL com IBS/CBS no documento | Bases de IRRF e CSLL sem IBS/CBS (correções 17 e 27/11) |
| FS07 | INSS com teto mensal (Configurador) | Segundo documento do mês limitado ao saldo do teto |
| FS08 | Apuração de ISS + LP 750 | Título da prefeitura correta e lançamento contábil |

Consulta de apoio (só leitura):

```sql
SELECT F3_FILIAL, F3_NFISCAL, F3_SERIE, F3_ENTRADA, F3_CODISS, F3_ALIQICM, F3_BASEICM, F3_VALICM, F3_RECISS, F3_TIPO
FROM SF3$(SUF)
WHERE D_E_L_E_T_ = ' ' AND F3_FILIAL = '$(FIL)' AND F3_TIPO = 'S'
  AND F3_ENTRADA BETWEEN '$(DATAINI)' AND '$(DATAFIM)'
ORDER BY F3_ENTRADA, F3_NFISCAL;
```

> No livro fiscal o ISS usa os campos `F3_BASEICM`/`F3_VALICM`/`F3_ALIQICM` com `F3_TIPO = 'S'`. Confirmar no dicionário local antes de tirar conclusões.

---

## 8. Cuidados

### 8.1 TES × Configurador
1. Mesmo tributo na TES e no Configurador soma em dobro no total da nota [1018568875].
2. Cliente novo na 2510 não tem mais os campos de escrituração da TES: tudo no FISA170 [705461460].
3. Ao migrar a retenção para o Configurador, a natureza para de reter. Conferir antes do fechamento [923184811].
4. `MaCalc*`, `MAEXCEFISC` e `MaExcecao` são do cálculo legado. Não presumir que alcançam regras do FISA170 [`06` §3.3].

### 8.2 ISS
1. O primeiro item do pedido decide o município (`B1_MEPLES`) [654295834].
2. Sem prefeitura (CE1/`MV_FPADISS`), a apuração não gera título. A prefeitura precisa de `A2_COD_MUN` e `A2_EST` corretos.
3. `MV_VRETISS` não impede a escrituração do ISS retido quando `A1/C5_RECISS` mandam reter.
4. `MV_ISSRETD = .T.` retém ISS na entrada mesmo sem a natureza pedir [272713962].
5. Serviços diferentes no mesmo pedido pedem `MV_NFEQUEB = .T.` [236588538].
6. Competência do ISS retido: no pagamento (tomados no Bloco B, Recife, Resende) ou na emissão. Conciliar por município.
7. Leiautes municipais do TDN são antigos (vários de RPS). Validar no portal da prefeitura, sobretudo com a NFS-e nacional.

### 8.3 Pontos de entrada
1. `MT920PN` compilado tira a tela da MATA920. Nunca compilar "para testar" [706123748].
2. `MT920IT` e `MTA920C` ignoram alteração de tributo; `MTA920I` grava tudo (SF2, SD2, SFT, SF3) [706117958].
3. Nomes enganam: `MT920TOK` é validação de **exclusão** [706121037]; `MA920AQISS` fala de ISS no título e de Funrural no corpo [655865686].
4. `MT089CD` desliga o desempate padrão da TES Inteligente [702350420].
5. Não há PE documentado para CBS/IBS. Customização da reforma lê F2D/CJ3 pelas classes `TCIWritten`/`TCIProcessing`.
6. Muito conteúdo do Banco de Conhecimento é P10/P11. Conferir contra a 2510.

### 8.4 Obrigações
1. EFD Contribuições ⚠️ pré-2027: apurar na FISA001 antes de gerar a FISA008. Não usar a MATA996 antiga [715144991]. Planejar o encerramento de 2026.
2. DCTF (MATA978) e PER/DCOMP do TDN são leiautes antigos. Não usar como base de escopo [655865674].
3. Compartilhamento de tabelas fiscais: a TOTVS não recomenda mudar CD2, CDA, SD1, SD2, SF1, SF2, SF3, SF6, SFT [852899309].
4. Registro 1601: CRJ e CRQ precisam do mesmo compartilhamento de SF3/SFT [770963231].
5. SPED agendado: parâmetro novo do wizard precisa ir também ao scheduler [745133327].

### 8.5 Fonte com erro, contradição ou nome duvidoso
| Ponto | O que o TDN diz | Fazer |
|---|---|---|
| `MV_EMIENT` | .T. = entrada [773514948] × .T. = emissão [691464889] | Testar |
| Limite do ISS retido (Porto Alegre) | `MV_MRETISS` e `MV_VRETISS` na mesma página [701692625] | Conferir no SX6 |
| `MV_ISS_IRF`, `MV_ISS_CSL`, `MV_ISS_PIS`, `MV_ISS_COF` | Ativos na tabela de parâmetros; "obsoletos" na apuração de ISS [654295834] | Conferir no SX6 e não usar sem teste |
| Órgão público | `A1_TPESSOA = "EP"` no exemplo × `A1_PESSOA` no texto [699814932] | Conferir no SX3 |
| RPS (MATA916) | Cliente lido da SA2 [765100213] | É SA1 |
| Posição da TES no ExecAuto | "penúltima" [948262833] × "última" [702352726] | Testar |
| cClassTrib | Exemplo com 7 dígitos ("0000001"); o certo é 3 de CST + 3 de CCT [1003474381] | — |
| `CKB_PREDCB` | Descrito como "Redução do IBS", mas é da CBS [1016677315] | — |
| TIT | Cards de "ISS devido" e "ISS retido" com textos trocados [919061294] | Conferir contra o livro |

### 8.6 Limites do TDN para serviços
- Sem NFS-e nacional, Reinf, DIRF, apuração CBS/IBS e apuração assistida (§0).
- Smart View e funções da seção própria são da Argentina, Colômbia, México e Paraguai: nada de serviço no Brasil [`01` §5].
- As declarações municipais com página própria cobrem poucos municípios. Se o do cliente não estiver no catálogo `04` §1.4, confirmar o `.INI` com a TOTVS.

---

## 9. Checklist de liberação para produção

- [ ] Expedição Backoffice com corte em 07/12/2026 ou posterior, e pacotes da §5.6 aplicados.
- [ ] Decisão TES × Configurador registrada, por tributo e por filial.
- [ ] CC2, CE1, CCQ, CDN e produtos SV conferidos por município.
- [ ] `MV_F3RECIS`, `MV_ISSXMUN`, `MV_FPADISS` e `MV_EMIENT` decididos e testados.
- [ ] Retenções de IRRF, INSS e CSLL no lugar certo (natureza ou regra financeira), sem PIS/COFINS de 2027 em diante.
- [ ] Testes FS01–FS08 com evidência.
- [ ] Smart View (FISSV002, FISSV022) funcionando para o fiscal do cliente.
- [ ] Declaração municipal gerada e aceita no validador da prefeitura.
- [ ] Apuração de ISS com título na prefeitura certa e LP 750 contabilizando.
- [ ] Customizações que leem SF4/SF3 revisadas para F2D/CJ3.

## 10. Volta atrás

- **Regra do Configurador errada:** encerrar a vigência (`F2B_VIGFIM`) e criar outra. Regra aprovada não volta para teste.
- **Livro gravado errado:** corrigir a origem (TES, regra, documento) e reprocessar na MATA930. Acerto de livro direto é último recurso.
- **Apuração de ISS:** estornar (LP 751) e apurar de novo.
- **TES Inteligente replicada errado (`MV_FISCOPY`):** excluir filial por filial, pelo log em `\SYSTEM\FISCOPY`.

## 11. Papéis

| Papel | Responsabilidade |
|---|---|
| Consultor fiscal | Decisões da §3, cadastros de ISS, regras do Configurador, testes |
| Fiscal do cliente | Alíquotas e regras por município, CPOM, leiaute da declaração, validação do Smart View |
| Contabilidade | LP 750/751, 767/768 |
| TI / TOTVS | Expedição, UPDDISTR, menus, Smart View, TSS |

## 12. Tabelas, campos e referências

| Tabela | Conteúdo |
|---|---|
| SF4 / SFM | TES / TES Inteligente |
| SF3 / SFT | Livro por documento / por item |
| CC2, CE1, CE2 | Município, alíquota de ISS por município e serviço, amarração entradas × saídas |
| CCQ, CDN, CLI | Código de serviço (9 posições), de-para com a LC 116, CPOM |
| F1N–F1U, CLL | Apuração do Bloco B (DF), COSIF |
| F2B, F27, F28, F20–F26, F2E, F2C, F2D | Configurador: regra, base, alíquota, perfis, tributo, ID TOTVS, valor |
| CJ2, CJ3, CKB, CI1 | Escrituração, escrituração gravada, cClassTrib, IndOp |
| CK6–CKC, CJ8, CJL, CKA | Mensagens |
| CJA, CJ9, CDA, CJV, CJW | Ajustes de lançamento e regra de apuração |
| SFE, SE1, SE2 | Retenções e títulos |

## 13. Catálogos detalhados (estudos/fiscal-tdn)

| Arquivo | Conteúdo |
|---|---|
| `01-nucleo.md` | Visão, ciclo de vida, parâmetros MV_ (alta e média relevância), integrações, funções MaFis, Smart View, 36 FAQs |
| `02-configuracoes.md` | 175 páginas de configuração; TES e TES Inteligente; ISS; IRRF, INSS, CSLL, órgão público; ExecAuto MATA910/920/089/943 |
| `03-menu-atualizacoes.md` | 284 páginas de Atualizações; Configurador (telas, campos, 16 novidades); cadastros e movimentos; SPED |
| `04-menu-miscelanea.md` | Obrigações (catálogo de municípios), MATA950, CPOM, SPED, EFD Contribuições ⚠️, apuração de ISS, Bloco B, Simples, TIT |
| `05-consultas-expedicao-requisitos.md` | Smart View, livros oficiais, listagem de conferência, dashboard; 2.394 itens da Expedição Contínua; pacotes; especificações; checklist 2027 |
| `06-pes-banco-conhecimento.md` | 224 PEs por rotina + top 20; 237 entradas do Banco de Conhecimento + top 20; municípios e estados |
| `07-localizaciones.md` | 128 páginas de outros países; nada do Brasil |

Cópia bruta (fora do git): `C:\TOTVS\notas-tdn\fiscal-20261223\` (JSON, `secoes\*.md`, `indice.csv`, `resumos\`).

## 14. Próximos passos sugeridos

1. Com o SQL Server ligado, rodar a consulta da §2 e resolver a tabela da §8.5.
2. Rodar FS01–FS08 no local, com pedido do Robson.
3. Conferir a expedição de cada cliente da reforma contra a §5.6, sem misturar clientes.
4. Pedir à TOTVS a documentação da apuração CBS/IBS e da NFS-e nacional, que não está no TDN do Fiscal nem no do Faturamento.

## Histórico

| Data | Versão | O que mudou |
|---|---|---|
| 2026-12-23 | 1.0 | Leitura integral da árvore Fiscal - Protheus 12 (1.517 páginas) e síntese |
