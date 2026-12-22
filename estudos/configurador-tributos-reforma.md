# Configurador de Tributos (FISA170) e Reforma Tributária

Estudo de 01/12/2026. Fontes:
- dicionário, menus e parâmetros do Protheus local 12.1.2510;
- TDN: [Central de Conteúdo – Reforma Tributária e Configurador de Tributos](https://tdn.totvs.com/pages/viewpage.action?pageId=945408020) e [Como configurar o RAD do CBS/IBS para vendas](https://tdn.totvs.com/pages/viewpage.action?pageId=1150749422);
- Central de Atendimento TOTVS: [Como configurar o cálculo do CBS/IBS no Configurador de Tributos](https://centraldeatendimento.totvs.com/hc/pt-br/articles/56857315409299) (23/11/2026);
- **atualização de 22/12/2026:** índice TDN [CFGTRIB - Configurador de Tributos - P12](https://tdn.totvs.com/display/public/PROT/CFGTRIB+-+Configurador+de+Tributos+-+P12) (29 temas). Resumo de cada tema e pendências da leitura em [`configurador-tdn-p12-temas.md`](configurador-tdn-p12-temas.md).

> **Aviso:** regra tributária muda com frequência (leis complementares, notas técnicas, expedições contínuas). Este estudo descreve **como a ferramenta funciona** e as **boas práticas de implantação**. Alíquotas, bases e classificações de cada operação devem ser validadas pelo fiscal ou contador do cliente e conferidas na legislação e na TDN vigentes.

---

## 1. O que é o Configurador de Tributos

É a rotina (`FISA170`; no Livros Fiscais: SIGAFIS > Atualizações > Facilitadores > Configurador de Tributos; também nos menus de Financeiro, GFE e TMS) que permite **cadastrar o cálculo de qualquer tributo por regras**, sem depender de campos fixos da TES ou de customização. Em vez de "a TES calcula ICMS assim", define-se:

> **Para estes produtos + nestas operações + com estes participantes + entre estas UFs → base X, alíquota Y, escrituração Z, título W.**

Segundo a TOTVS, ele **será a rotina oficial** para os tributos da reforma (CBS, IBS e Imposto Seletivo) e para as mudanças de legislação daqui em diante. Os tributos da reforma **só** são calculados por ele. A migração total do cálculo da TES para o Configurador está prevista para a **12.1.2610**. Até lá o cálculo pela TES continua disponível, inclusive em 2027 (TDN "Campos que Permanecem no TES").

## 2. Como ele é montado: a "árvore" de uma regra

```
                 ┌────────────── REGRA TRIBUTÁRIA (F2B) ───────────────┐
                 │   = "Regra de Cálculo – Documentos Fiscais"         │
                 │   vigência · tributo · perfis · regras abaixo       │
                 └───┬──────────┬──────────┬──────────┬───────────┬────┘
                     │          │          │          │           │
   PERFIS (onde se aplica)      │          │          │           │
   F20 cabeçalho                │          │          │           │
   F24/F25 produto ─┐           │          │          │           │
   F22 participante ├─ quem/o quê│          │          │           │
   F23/F26 operação │ (CFOP)    │          │          │           │
   F21 origem/destino (UFs) ────┘          │          │           │
                     ▼                     ▼          ▼           ▼
          BASE (F27)              ALÍQUOTA (F28)   ESCRITURAÇÃO   FINANCEIRO
          regra de base de cálculo regra de alíquota (CJ2/CJ3)    regra financeira
          (fórmula, tipos 01..11)  (fixa, URF, informada) CST, livro, (F2B_RFIN → FKK...)
                                   URF: F29/F2A        total da NF  título, retenção, RAD
                     │
                     ▼
         TRIBUTO (F2E) cadastro: CBSFED, IBSEST, ICMS, PIS, ISS...
                     │
                     ▼
         CÁLCULO NA NOTA → F2D (tributos genéricos calculados) / FKQ
                     │
                     ▼
         APURAÇÃO (F2G regra, F2H apuração, F2I saldos, F2J/F2K resumos, F2L títulos, F2M ajustes)
```

| Tabela | Conteúdo |
|---|---|
| `F2E` | **Cadastro de tributo** (código, descrição, ID) |
| `F20` | Perfis tributários (cabeçalho) |
| `F24` / `F25` | Perfil de **produto** e produto × origem |
| `F22` | Perfil de **participante** (clientes e fornecedores) |
| `F23` / `F26` | Perfil de **operação** (CFOPs) e tipo de operação |
| `F21` | Perfil de **origem/destino** (UFs) |
| `F27` | **Regra de base de cálculo** (inclusive fórmula manual) |
| `F28` | **Regra de alíquota** |
| `F29` / `F2A` | Unidade de Referência Fiscal (URF) e valores |
| `F2B` | **Regra tributária** = regra de cálculo de documentos fiscais (amarra tudo; tem vigência) |
| `CIN` | **Cadastro de fórmulas** (operandos e regras usados nas fórmulas) |
| `CIT` / `CIX` / `CIY` | Tributo × regra · cabeçalho do ISS (código de serviço) · alíquota do ISS por município (ver pendência em `configurador-tdn-p12-temas.md` §5) |
| `CJ0` / `CJ1` | CST (cabeçalho e itens) |
| `CJ2` / `CJ3` | **Regra de escrituração** (livro, CST, composição do total da NF) |
| `CJ4`–`CJ7` | Guia de recolhimento e código de receita |
| `CJ9` / `CJA` | Regras de ajuste de lançamento (apuração) |
| `F2D` / `FKQ` | Tributos calculados nos documentos |
| `F2G`–`F2N` | Apuração dos tributos genéricos e títulos da apuração |
| `CKB` | **Classificação tributária IBS/CBS** (cClassTrib): CST, CCT, % de redução de CBS e IBS. Importada de CSV |
| `CJN` / `CK5` | Crédito presumido de IBS/CBS: tabela de códigos e dado adicional `CCREDPRES` na regra de cálculo |
| `CK2`–`CK5` | Dados adicionais (marcadores, release 2510): cadastro, escrituração, perfil de operação (ex.: `COMPRA_GOV`), regra de cálculo |
| `CI6` / `CI7` | Política do tributo para nota vinculada (aba "Pol. Tributo" do perfil de operação) |
| `F2C` | Tributos de/para (legado × configurador) e catálogo de IDs TOTVS |

**Variáveis da fórmula de base** (exemplo oficial): `O:VAL_MERCADORIA`, `O:FRETE`, `O:SEGURO`, `O:DESPESAS`, `O:DESCONTO` (valores da operação), `VAL:<código>` (valor já calculado de outro tributo, ex.: `VAL:I00001` ICMS) e `T:VAL:<ID TOTVS>` (o mesmo, pelo ID universal: `T:VAL:000062` CBS, `T:VAL:000060` IBS, `T:VAL:000063` IS; expedição de abril/2026). O `T:` deixa a fórmula igual em todos os clientes, porque não depende do código local do tributo.

## 3. A reforma tributária em uma página

| Conceito | O que muda |
|---|---|
| **IVA dual** | **CBS** (federal) substitui PIS e COFINS. **IBS** (estados e municípios, via Comitê Gestor) substitui ICMS e ISS. |
| **Imposto Seletivo (IS)** | Sobre bens e serviços prejudiciais à saúde e ao meio ambiente |
| **Não cumulatividade plena** | Crédito amplo sobre o que foi adquirido; tributo só sobre o valor agregado |
| **Destino** | IBS fica com o estado e o município de **consumo** |
| **Cálculo "por fora"** | Tributo destacado à parte do preço |
| **IPI** | Continua (Zona Franca de Manaus) |
| **Base legal** | LC 214/2025 |

### Linha do tempo (resumo; conferir sempre a legislação vigente)
| Ano | O que acontece | Impacto prático no Protheus |
|---|---|---|
| **2026** | **Ano-teste:** CBS 0,9% e IBS 0,1% destacados no documento, compensáveis. Quem cumpre as obrigações (inclusive os eventos da reforma) fica **dispensado do recolhimento** | Destacar CBS/IBS nas notas; valores **informativos**, sem compor o total; integrar ao TAF e enviar os eventos |
| **2027** | CBS plena; PIS e COFINS extintos; IS começa; IBS ainda simbólico (nos exemplos oficiais, 0,05% estadual + 0,05% municipal) | Tributos **passam a compor o preço**: revisar a regra de escrituração (`CJ2_STOTNF`) para somar na NF e na duplicata; desligar PIS e COFINS nas regras |
| **2029–2032** | Transição gradual: ICMS e ISS caem e IBS sobe | Regras com **vigência** por período; convivência de ICMS/ISS e IBS |
| **2033** | Modelo pleno; ICMS e ISS extintos | Só CBS, IBS e IS |

## 4. Configuração do CBS/IBS: o caminho oficial

Passo a passo baseado no artigo da TOTVS (23/11/2026), revisto com o TDN em 22/12/2026. Os valores são **exemplo** e precisam ser validados pelo fiscal.

**Atalho de 2026:** Regra de Cálculo – Documentos Fiscais > Outras Ações > **Carga Regras de Cálculo CBS/IBS** cria, na filial logada, TPP001, TB0001, TA0001 (0,9%), TA0002 (0,1%), TR0001 (CBSFED) e TR0002 (IBSEST), com vigência 2026 e status Em teste. Os prefixos TPP, TB, TA e TR ficam reservados. A base da carga subtrai PIS e COFINS: **não copiar para 2027**.

1. **Tributos (`F2E`):** CBSFED (CBS Federal, ID 000062), IBSEST (IBS Estadual, ID 000060) e, quando aplicável, IBS Municipal.
2. **Perfis:**
   - Produto: perfil com **TODOS** os produtos.
   - Operação: perfil padrão **000051 – Todos os CFOPs**.
   - Participante: TODOS os clientes e fornecedores (loja `ZZ` ou o tamanho da loja do ambiente).
   - Origem/destino: perfil padrão **000002 – Todas as UFs**.
3. **Ordem importa:** configurar **antes** os tributos que entram na base do CBS/IBS (no exemplo, ICMS, PIS e COFINS pelo próprio Configurador). A base do CBS/IBS referencia o valor calculado deles.
4. **Base de cálculo (`F27`):** tipo **11 – Fórmula manual**.
   - **2026** (exemplo oficial do artigo): `( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS ) - ( O:DESCONTO + VAL:P00002 + VAL:C00001 + VAL:I00001 )`. Na nota de R$ 1.000 com ICMS 120, PIS 14,52 e COFINS 66,88, a base fica em R$ 798,60.
   - **2027 em diante** (TDN, base "atualizada para 2027"): `( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS + O:VAL_II + T:VAL:000063 ) - ( O:DESCONTO + O:VAL_ICM_TRIBUTADO + O:VAL_DIFAL + O:VAL_FECP + O:VAL_FCPDIF + O:VAL_ISS_TRIBUTADO )`. **Sem PIS/COFINS** (extintos em 01/01/2027), com o IS. Os operandos `O:VAL_*_TRIBUTADO` trazem o valor calculado pela TES ou pelo Configurador.
   - **Para serviços:** o termo que importa é o `O:VAL_ISS_TRIBUTADO`. A fórmula final é do fiscal do cliente (memória de cálculo, controle T04).
5. **Alíquota (`F28`):** tipo **04 – Informada manualmente** (em 2026: CBS 0,9% e IBS 0,1%).
6. **Escrituração (`CJ2`):** importar a tabela **cClassTrib IBS/CBS** (vai para a `CKB`) e definir CST/cClassTrib.
   - Em 2026 os valores são informativos.
   - **A partir de 01/01/2027**, para o título nascer com o mesmo total da NF, usar `CJ2_STOTNF = 6` (soma CBS/IBS no total e na duplicata).
   - Exceção no RAD: no Contas a Pagar com fato gerador competência, usar `5` (soma só no total da nota). Ver `manuais/tributos-rad-ibs-cbs.md`.
7. **Regra de cálculo (`F2B`):** uma para CBSFED e uma para IBSEST, amarrando tributo, perfis, base, alíquota e escrituração, **com vigência**. Na 2510 a regra nasce "1 – Em teste" e só calcula nas notas depois de **"2 – Aprovada"** (aprovada não volta para teste; regras encadeadas são aprovadas juntas).
8. **Regra financeira (opcional, `F2B_RFIN`):** necessária para gerar títulos do tributo, por exemplo no **RAD**.
9. **Conferir:** Central de Diagnóstico (Shift+F6) com IBS e CBS em OK **na filial**; pedido de venda e nota; relatórios "Listagem de Conferência de Tributos" (`FISSV022`, citado no artigo) e, pelo TDN, `FISS173` (tributos por documento) e `FISR160` (conferência da escrituração).
10. **Transmissão:** configurar os campos IBS/CBS nos documentos eletrônicos e no TSS.

### RAD – Recolhimento pelo Adquirente (vendas)
- **O que é:** o **cliente** recolhe o CBS/IBS direto ao Fisco, em vez de pagar ao fornecedor.
- **Disponível** no pacote acumulado do Backoffice de **dezembro/2026**: patch + UPDDISTR + parâmetro **`MV_TIPIMP`** (habilita os novos tipos de título).
- **Só pelo documento de saída** (`MATA461`), por acordo prévio. Não funciona incluindo o título direto no `FINA040`.
- **Tipos de título de abatimento:** `CB-` (CBS), `BE-` (IBS estadual), `BM-` (IBS municipal).
- **Fato gerador:**
  - Competência: os abatimentos são gerados na emissão.
  - Caixa: os títulos de tributo são gerados na baixa, e o valor aparece como "Retenções".
- **Regra financeira:** regra de título (tipo de movimento "1 – abatimento") + regra de retenção ("1 – não acumula") + regra financeira com `FKK_VLNOTA = 3` (sem ação).

## 5. Integrações que dependem do Configurador

| Destino | Como |
|---|---|
| **Documento fiscal** (pedido, NF de entrada e saída) | Cálculo em tempo real pelas regras; resultado em `F2D`/`FKQ` |
| **Financeiro** | Regras financeiras geram títulos de tributo, retenções e RAD |
| **Livros e apuração** | Regra de escrituração (CST, livro) e apuração dos tributos genéricos (`F2G`–`F2N`) |
| **TAF** | O TSI leva CBS/IBS calculados para a tabela **`C35`** (expedição contínua de 12/2025 em diante) |
| **Eventos da reforma** | Monitor de Eventos do TAF (`TAFA635`) usa CBS/IBS e cClassTrib das notas (ver `taf-como-funciona.md`) |
| **Contabilidade** | Lançamentos dos novos tributos (CBS, IBS UF, IBS Mun) a configurar no plano de contas e nos LPs |

## 6. Boas práticas de implantação junto à reforma

### 6.1 Estratégia
1. **Uma fonte de cálculo por tributo.** Tributo calculado pelo Configurador não deve ser calculado também pela TES ou por customização (se estiver nos dois, o Configurador sobrescreve). O `F2C` (de/para) ajuda na transição. **Direção da dependência:** tributo da TES não pode depender de tributo do Configurador (IBS/CBS não entram na base de ICMS/ISS calculados pela TES). O contrário pode: o Configurador consome valores da TES (`O:BASE_ISS`, `O:VAL_ISS`, `O:VAL_ISS_TRIBUTADO`).
2. **Comece pelo genérico e trate as exceções.** Perfis "TODOS" para a regra geral, mais perfis específicos para as exceções (reduções, isenções, regimes específicos). É mais fácil de manter do que centenas de perfis.
3. **Respeite a ordem de dependência.** Tributo que entra na base de outro é configurado e testado primeiro.
4. **Use vigência, não edição.** Para mudanças legais (2026 → 2027 → 2029…), criar **nova regra com data inicial**, em vez de alterar a regra vigente. Preserva o histórico e permite reprocessar períodos antigos.
5. **Nomenclatura padronizada** para perfis e regras (ex.: `CBS-GERAL-2026`, `IBS-RED60-SAUDE`). Em auditoria, o nome precisa explicar a regra.
6. **cClassTrib em cada produto e operação.** É a classificação que define redução, crédito presumido e CST na reforma. Importar a tabela oficial (CSV para a `CKB`) e revisar o cadastro de produtos e serviços **antes** de emitir. Na escrituração, `CJ2_CSTCCT` preenchido bloqueia o CST legado: não dá para usar as duas formas na mesma regra.
7. **Compartilhamento decidido antes do cadastro.** F20 a F26 no mesmo modo; CIO exclusiva com perfis compartilhados é proibido (`configurador-tdn-p12-temas.md` §2.7).
8. **Perfis por filtro.** O Otimizador de Perfis mantém o perfil sozinho (ex.: `B1_TIPO = SV`). Exige cadastro de cliente em MVC.

### 6.2 Controles
| # | Controle | Como |
|---|---|---|
| T01 | Só o fiscal altera regras e perfis | Acesso ao `FISA170` restrito por grupo; demais usuários só consultam. O privilégio precisa incluir as rotinas internas usadas (FISA168, FISA160B…) |
| T02 | Rastro de alterações | Audit Trail ligado em `F2B`, `F27`, `F28`, `F2E`, perfis (`F20`–`F26`) e `CJ2` |
| T03 | Mudança testada antes da vigência | Toda regra nova passa pela homologação com a matriz de cenários (6.3). Na 2510: regra "Em teste" + Simulador (Operação ou Comparativo) e só depois "Aprovada" |
| T04 | Memória de cálculo aprovada | Para cada regra, a memória de cálculo é assinada pelo fiscal ou contador |
| T05 | Conferência mensal | Relatório de conferência (`FISSV022`) × apuração × contabilidade × TAF (`C35`) |
| T06 | Produtos sem cClassTrib | Consulta mensal de produtos e serviços ativos sem classificação |
| T07 | Notas sem CBS/IBS onde deveria haver | Conferência por CFOP e espécie no período |
| T08 | Eventos da reforma enviados no prazo | Monitor de Eventos sem pendências (condição para a dispensa de 2026) |
| T09 | Configuração mínima por filial | Central de Diagnóstico com IBS e CBS em OK em **cada** filial (regra existe, aprovada, escrituração com cClassTrib) |

### 6.3 Matriz mínima de cenários de teste (empresa de serviços)
| # | Cenário | Conferir |
|---|---|---|
| R01 | Serviço tributado normal, cliente contribuinte | Base (com exclusões), alíquotas 2026, destaque na NFS-e, `C35` no TAF |
| R02 | Serviço para consumidor final / pessoa física | Mesmo cálculo; destino |
| R03 | Serviço com redução de alíquota (cClassTrib com % de redução) | `CKB_PREDCB` / `CKB_PREDIB` aplicados |
| R04 | Serviço com retenções federais (IR, CSRF, INSS) | Retenções atuais convivendo com CBS/IBS no título |
| R05 | Cliente optante do Simples | Tratamento definido pelo fiscal |
| R06 | Serviço tomado (entrada) | Crédito de CBS/IBS na entrada |
| R07 | Cancelamento e devolução | Estorno do CBS/IBS calculado. A devolução usa a versão da regra da **data da nota original** (devolução em 2027 de nota de 2026 segue a regra de 2026) |
| R08 | Virada 2026 → 2027 | Nova regra com vigência 01/01/2027; `CJ2_STOTNF = 6`; NF e título com o mesmo total |
| R09 | RAD (quando houver acordo) | Títulos `CB-`/`BE-`/`BM-` e baixa líquida |
| R10 | Integração TAF e eventos | TSI grava `C35`; evento da reforma gerado e aceito no ambiente de testes |

### 6.4 Cuidados específicos para serviços
- **ISS continua até 2032.** Na transição convivem ISS (caindo de 2029 a 2032) e IBS (subindo). As regras precisam de vigência por ano.
- **NFS-e:** o leiaute nacional da NFS-e recebe os campos de IBS/CBS. Conferir o suporte do TSS e do município do cliente.
- **Base de cálculo:** validar com o fiscal o que entra e o que sai (ISS, PIS e COFINS no período de convivência).
- **Retenções atuais** (ISS retido, IR, CSRF, INSS) seguem até sua extinção. Não confundir retenção com RAD.

### 6.5 Desligamento automático de PIS/COFINS em 01/01/2027
Fonte: TDN "CFGTRIB – Desligamento Automático de PIS/COFINS" (pageId 1103673321, lido em 03/12/2026 e de novo em 22/12/2026). Na leitura de 22/12 a página diz: fontes `FISXPIS` e `FISXCOFINS` com data posterior a 25/11/2026; pacote de fonte e dicionário pela expedição contínua do Fiscal **até 15/12/2026**; funcionalidade **em teste com clientes piloto**. Conferir a data dos fontes no RPO de cada cliente antes de contar com a trava.

**Para que serve:** impedir que o Protheus calcule e grave PIS e COFINS em documentos (entrada e saída) com data a partir de 01/01/2027, quando os dois são extintos. Evita passivo, inconsistência na EFD-Contribuições e a revisão manual de TES e fornecedores. Também mantém neutros o custo do estoque e as fórmulas de outros tributos que dependem de PIS/COFINS.

**O desligamento depende de quem calcula:**

| Quem calcula | Como desliga | Efeito |
|---|---|---|
| **TES (legado)** | Parâmetro **`MV_DESPICO`** (caractere) com a data de corte, ex. `01/01/2027` | Base, alíquota e valor gravados com **zero**, mesmo com a TES configurada para calcular. **Nenhum título de retenção de PIS/COFINS** no SE2. O TDN continua ambíguo sobre o parâmetro vazio (a mesma página diz que `" "` liga e desliga a trava): **não esvaziar** sem confirmar com a TOTVS |
| **Configurador de Tributos** | `MV_DESPICO` **não** vale. Usa o **`F2B_VIGFIM`** (data final de vigência) de cada regra de cálculo | A regra deixa de calcular depois da data final |

**Facilitador "Altera Regra em Lote":** em Regra de Cálculo – Documentos Fiscais > Outras Ações > Altera Regra em Lote.

| Campo | Uso |
|---|---|
| ID Totvs | Tributo cujas regras terão a vigência encerrada (`F2E_IDTRIB`) |
| Filial | Filiais alcançadas |
| Nova Data de Vigência | Data final a gravar no `F2B_VIGFIM` |
| Seleciona Regras | **1 – Automático:** todas as regras do ID e das filiais · **2 – Manual:** escolher as regras numa lista |
| Gera Excel para conferência | **2 – Sim:** gera um `.XML` (abre no Excel) com filial, tributo, regra, descrição, vigência final anterior e nova |

**Armadilhas:**
- **A data só pode ser corrigida "para trás".** Se gravar uma data posterior à certa (10/01/27 em vez de 01/01/27), dá para refazer. Se gravar uma data anterior à certa (01/01/27 em vez de 03/01/27), as regras ficam com vigência vencida e o facilitador **não as encontra mais** ("Não existem Regras para atualizar"). Conferir a data antes e gerar sempre o Excel de conferência.
- **Regras dependentes:** se outra regra (ex.: ICMS) debita ou credita o valor de PIS/COFINS na base, esse valor passa a ser **zero** quando a regra de PIS/COFINS sai de vigência. Revisar as fórmulas que usam `VAL:` de PIS/COFINS (ver `configurador-tributos-formulas.md`), inclusive a base do CBS/IBS do exemplo oficial (seção 4), que subtrai PIS e COFINS.
- Cliente que calcula PIS/COFINS **parte pela TES e parte pelo Configurador** precisa das duas ações: o `MV_DESPICO` e o fim de vigência no `F2B`.

**Tabelas afetadas:** SF4, SD1, SD2, SF3, SFT, SE1, SE2, FK1, FK2 (regime de caixa), F2B, F2E.

**Na virada de 2027 (cenário R08), incluir:**
1. Conferir `MV_DESPICO`.
2. Encerrar com o facilitador as regras de PIS e de COFINS em 31/12/2026, ou na data que o fiscal definir.
3. Testar uma nota de 2026 (calcula) e uma de 2027 (não calcula; sem retenção no SE2).

**No ambiente local (03/12/2026):**
- O `MV_DESPICO` já existe (filial em branco), com o conteúdo `" "` gravado literalmente (aspas e espaço). Conferir na interface o que isso significa antes de mudar: a descrição do próprio TDN é ambígua sobre o conteúdo padrão.
- O campo `F2B_VIGFIM` existe no dicionário.
- As regras `PISMP` e `COFMP` estão com vigência inicial 01/01/2000 e **sem data final**.

## 7. Situação no ambiente local

| Item | Situação | Leitura |
|---|---|---|
| Configurador | Em uso parcial: 58 tributos cadastrados (`F2E`), 128 regras (`CIN`), 6 regras tributárias (`F2B`), 60 perfis (`F20`) e muitos perfis de operação e de origem/destino | Base de exemplos para estudar a estrutura |
| **`MV_RTC55`** | **01/01/2026, "Ativa Reforma Tributária"** | A reforma está ativa no ambiente desde 01/01/2026 |
| CBS / IBS | **Não cadastrados** como tributo no `F2E` (só ISS e ISS bitributado entre os de serviço) | Seguir a Seção 4 para criar |
| cClassTrib (`CKB`) | Estrutura no dicionário, **tabela física inexistente** | Importar a tabela cClassTrib para criar e popular |
| Crédito presumido (`CJN`) | Estrutura no dicionário, sem tabela física | — |
| Regras financeiras (RAD) | Exigem o pacote de 12/2026 e o `MV_TIPIMP` | Avaliar ao aplicar o pacote |

Criar tributos, perfis e regras grava no dicionário de regras do ambiente. Só com pedido do Robson.

## 8. Armadilhas

| Sintoma | Causa | Solução |
|---|---|---|
| Base do CBS/IBS errada | Tributo da fórmula (ICMS, PIS, COFINS, ISS) não configurado antes ou com ID errado na fórmula | Configurar a dependência primeiro; conferir os IDs `VAL:` |
| Imposto calculado em dobro | Mesmo tributo pela TES e pelo Configurador | Uma fonte por tributo; revisar a TES e o `F2C` |
| Título diferente do total da NF em 2027 | Regra de escrituração ainda no padrão de 2026 | `CJ2_STOTNF = 6` a partir de 01/01/2027 |
| Regra não aplica | Produto, participante, CFOP ou UF fora dos perfis; vigência não começou | Revisar os perfis e a data inicial |
| CBS/IBS não chega ao TAF | Integração sem a expedição de 12/2025 ou TSI parado | `taf-como-funciona.md` (V5R, documentos divergentes) |
| RAD não gera título | Tipos `CB-`/`BE-`/`BM-` não habilitados (`MV_TIPIMP`) ou título incluído pelo `FINA040` | Habilitar o parâmetro; usar o documento de saída |
| Histórico de cálculo perdido | Regra vigente editada em vez de criar nova vigência | Criar nova regra com data inicial |
