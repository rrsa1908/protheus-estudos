# Configurador de Tributos: fórmulas de base, cálculo e alíquotas

Versão 1 · 01/12/2026 · **Documento interno**. Complementa [`configurador-tributos-reforma.md`](configurador-tributos-reforma.md).

**Fontes:**
- dicionário (`F27`, `F28`, `F2B`, `CIN`, `CIT`) e configuração do Protheus local 12.1.2510;
- TDN: [Boas práticas das regras de cálculo](https://tdn.totvs.com/pages/viewpage.action?pageId=887731155), [Cálculos no Configurador](https://tdn.totvs.com/pages/viewpage.action?pageId=676039354), [Impostos retidos em prestação de serviços](https://tdn.totvs.com/pages/viewpage.action?pageId=758506302), [Código de serviço do ISS por perfil de operação](https://tdn.totvs.com/pages/viewpage.action?pageId=883676152);
- base legal: [Reforma Tributária – Ministério da Fazenda](https://www.gov.br/fazenda/pt-br/acesso-a-informacao/acoes-e-programas/reforma-tributaria) (EC 132/2023, LC 214/2025) e o [simulador de alíquotas do IBS/CBS](https://datanalytics.worldbank.org/simvat/).

**Ferramenta:** [`tools/diagnostico/auditar_configurador.sql`](../tools/diagnostico/auditar_configurador.sql), auditoria só leitura das regras e fórmulas (C01–C12).

> **Aviso:** as alíquotas e fórmulas dos exemplos ilustram **a técnica**. O enquadramento de cada operação (base, alíquota, retenção, redução) deve ser validado pelo fiscal ou contador do cliente e pela legislação vigente.

---

## 1. Como o Configurador calcula um tributo

```
             ┌──────────── REGRA DE CÁLCULO – DOCUMENTO FISCAL (F2B) ────────────┐
             │  tributo · vigência · perfis (produto, operação, participante, UF) │
             └───────┬──────────────────┬───────────────────┬────────────────────┘
                     │                  │                   │
          REGRA DE BASE (F27)   REGRA DE ALÍQUOTA (F28)   REGRA DE ESCRITURAÇÃO (CJ2)
          "B:<código>"          "A:<código>"              Tributado / Isento / Outros / Diferido
                     │                  │                   │
                     └──── FÓRMULA DE CÁLCULO (CIN) ───────┘
                           Tributado = B × A     (padrão; editável)
                           Isento    = B          (parcela isenta)
                           Outros    = B          (parcela outros)
                     │
                     ▼
             resultado gravado como BAS:<regra> · ALQ:<regra> · VAL:<regra>
             (e pode ser usado na fórmula de OUTRO tributo)
```

**Tudo vira fórmula.** Base, alíquota e valor ficam gravados como fórmulas na tabela **`CIN`**:
- `CIN_FORMUL`: a fórmula que o usuário escreve;
- `CIN_FNPI`: a mesma fórmula convertida pelo sistema para **notação polonesa reversa**, que é o que ele calcula (ex.: `B:ICMS * I:MVA` → `B:ICMS I:MVA *`).

## 2. A gramática das fórmulas

### 2.1 Prefixos (de onde vem cada valor)
| Prefixo | Significa | Tipo na `CIN` | Exemplo |
|---|---|---|---|
| `O:` | **Operando**: valor da operação, do documento | 0 | `O:VAL_MERCADORIA`, `O:FRETE`, `O:DESCONTO` |
| `I:` | **Índice** ou auxiliar (vem das regras por NCM ou por código de serviço) | 9 | `I:ALQ_SERVICO`, `I:ALIQ_NCM`, `I:MVA` |
| `B:` | **Regra de base de cálculo** já cadastrada (F27) | 1 | `B:ICMS` |
| `A:` | **Regra de alíquota** já cadastrada (F28) | 2 | `A:PIS` |
| `BAS:` | Base **calculada** de uma regra de tributo | 6 | `BAS:ICMSPD` |
| `ALQ:` | Alíquota **calculada** de uma regra de tributo | 7 | `ALQ:ICMSPD` |
| `VAL:` | Valor **calculado** de uma regra de tributo | 8 | `VAL:ICMSPD` |
| `ISE:` / `OUT:` / `DIF:` | Parcela isenta / outros / diferida da escrituração | 11 / 12 / 13 | `ISE:ICMSPD` |

`BAS:`, `ALQ:` e `VAL:` usam o **código da regra de cálculo** (F2B) do tributo de referência. Por isso a regra referenciada precisa existir **antes**. **A conferir:** os exemplos do TDN usam o código do **tributo** (`VAL:RENDME`, `VAL:INSS01`). Testar no editor de fórmulas antes de afirmar (`configurador-tdn-p12-temas.md` §5).

**Prefixo `T:` (expedição de abril/2026):** `T:VAL:`, `T:BAS:`, `T:ALQ:`, `T:ISE:`, `T:OUT:`, `T:DIF:` seguidos do **ID TOTVS** do tributo (ex.: `T:VAL:000062` CBS, `T:VAL:000060` IBS, `T:VAL:000063` IS). O sistema traduz o ID para o código local, então a fórmula serve em qualquer cliente. A fórmula de um tributo não pode citar o próprio ID, e dependência circular dá erro.

### 2.2 Operadores e constantes
- Operadores: `+`, `-`, `*`, `/` e parênteses `( )`.
- **Constante com vírgula decimal:** `7,6`, `0,9`, `18` (exemplos reais do ambiente: `A:COF` = `7,6`).
- **Alíquota em percentual:** a regra de alíquota guarda `18` para 18%. A fórmula padrão `B × A` já trata o percentual. Ao escrever fórmula própria, conferir o resultado com um caso numérico.

### 2.3 Operandos mais usados (`O:`)
| Grupo | Operandos |
|---|---|
| Valores do item | `O:VAL_MERCADORIA`, `O:TOTAL_ITEM`, `O:VAL_CONTABIL`, `O:VAL_DUPLICATA`, `O:QUANTIDADE`, `O:ZERO` (limites da regra de limitação: `O:VAL_MANUAL_MAX`, `O:VAL_MANUAL_MIN`) |
| Acessórios | `O:FRETE`, `O:SEGURO`, `O:DESPESAS`, `O:DESCONTO` |
| ICMS | `O:BASE_ICMS`, `O:VAL_ICMS`, `O:ALQ_ICMS`, `O:ICMS_RETIDO`, `O:ICMS_DESONERADO`, `O:ALQ_ICMSST` |
| **Serviços (ISS e INSS)** | **`O:DEDUCAO_MATERIAIS`**, **`O:DEDUCAO_SUBEMPREITADA`**, **`O:DEDUCAO_INSS`**, **`O:DEDUCAO_INSS_SUB`** |
| Simples Nacional | `O:ALQ_SIMPLES_NACIONAL_ISS`, `O:ALQ_SIMPLES_NACIONAL_ICMS` |
| Outros | `O:ALQ_CPRB`, `O:VAL_CRED_PRESU`, `O:ALQ_CREDPRESU`, operandos "última aquisição" (ressarcimento de ST) |

O ambiente local tem **63 operandos**. Catálogo oficial (106 operandos `O:` e `I:`), com o uso de cada um no nosso trabalho: [`configurador-operandos-catalogo.md`](configurador-operandos-catalogo.md). Lista do ambiente: `auditar_configurador.sql` ou `SELECT CIN_CODIGO, CIN_DESCR FROM CIN990 WHERE CIN_TREGRA='0'`.

### 2.4 Índices (`I:`)
| Índice | Para quê | De onde vem |
|---|---|---|
| **`I:ALQ_SERVICO`** | **Alíquota do serviço** (ISS) | **Regra de códigos de prestação de serviço**: alíquota do município (`CIY`) e, na falta dela, alíquota padrão da lei complementar (`CIT`) |
| `I:ALIQ_NCM` | Alíquota por NCM (mercadoria) | Regra por NCM |
| `I:MVA`, `I:PAUTA`, `I:MAJORACAO`, `I:PERC_REDUCAO_BASE`, `I:PERC_DIFERIMENTO` | ST, pauta, majoração, redução, diferimento | Regra por NCM |
| `I:ALIQ_TAB_PROGRESSIVA`, `I:DED_TAB_PROGRESSIVA`, `I:DED_DEPENDENTES` | **IR da pessoa física** (tabela progressiva) | Tabela progressiva e dependentes |
| `I:INDICE_AUXILIAR_*` | Índices auxiliares (MVA, majoração, FCA) | Cadastros auxiliares |

## 3. Regra de base de cálculo (F27)

| Campo | O que define | Boa prática |
|---|---|---|
| **Valor de origem** (`F27_VALORI`) | De onde parte a base | Usar **só** `01` valor da mercadoria, `02` quantidade, `03` valor contábil, `08` frete, `09` duplicata, `10` total do item ou **`11` fórmula manual**. Os demais **serão retirados** pela TOTVS |
| Desconto / frete / seguro / despesas | `1` sem ação · `2` subtrai · `3` soma | Montar a base pela regra, sem depender da TES |
| ICMS desonerado / ICMS retido | Somar ou subtrair da base | Usar quando a legislação manda |
| **% de redução** (`F27_REDBAS`) e **momento** (`F27_TPRED`) | Redução de base | `1` reduz antes das adições/deduções; `2` reduz depois. O momento muda o resultado: testar com caso numérico |
| Unidade (`F27_UM`) | Base por quantidade (pauta) | Só para tributo por unidade |

**Dica oficial:** criar a regra de base pensando **na base**, não no tributo. Se ICMS e IPI usam "mercadoria + frete + despesas − desconto", uma única regra serve aos dois.

**Exemplo real (ambiente local):** a regra `ICMS` usa valor de origem `01`, desconto `2` (subtrai) e frete, seguro e despesas `3` (soma). A fórmula gerada é `O:VAL_MERCADORIA - O:DESCONTO + O:FRETE + O:SEGURO + O:DESPESAS`.

## 4. Regra de alíquota (F28) e as três formas de configurar

| Valor de origem | Como funciona | Quando usar |
|---|---|---|
| **`04` Informada manualmente** | Alíquota fixa no campo `F28_ALIQ` (ex.: `0,9`, `7,6`) | Alíquota única para a operação (CBS/IBS de 2026, PIS/COFINS, retenções fixas). Exige **uma regra por alíquota** |
| **`05` URF** | Percentual de uma Unidade de Referência Fiscal (`F29`/`F2A`, valor por mês e ano) | Tributo atrelado a valor de referência (fundos estaduais, taxas) |
| **`06` Fórmula manual** | Fórmula com índices, por exemplo `I:ALQ_SERVICO` ou `I:ALIQ_NCM` | **Alíquota que varia** por serviço, município ou NCM: uma regra serve a todos |

Outros campos:
- `F28_TPALIQ`: `1` percentual ou `2` por unidade de medida (pauta).
- `F28_REDALI`: % de redução da alíquota.
- `F28_REDADC`: % de **redução adicional**, multiplicativa sobre a redução genérica (`F28_REDALI`). Pelo TDN, é o mecanismo da **compra governamental** e só vale com o dado adicional `COMPRA_GOV` no perfil de operação. Vai para `CJ3_REDADC` na nota (release 2510).

### Estratégia recomendada para ISS (serviços)
1. Cadastrar a **Regra de códigos de prestação de serviço**, com código do serviço, tributo ISS, **alíquota padrão** e **alíquotas específicas por município** (UF e código IBGE).
2. Regra de alíquota com valor de origem **`06`** e fórmula **`I:ALQ_SERVICO`**.
3. Uma única regra de cálculo de ISS atende todos os serviços e municípios. Mudou a alíquota de um município? Altera-se só a tabela de códigos de serviço.

O código do serviço pode ser amarrado ao **perfil de operação** (aba "Código de serviço"), para direcionar regras diferentes por serviço.

### Amarrações do ISS no Configurador (TDN, conferido em 16/12/2026)
Fontes: TDN "CFGTRIB - Código de Serviço ISS por Perfil de Operação" (pageId 883676152) e "CFGTRIB - Cálculo de Impostos Retidos na Fonte em Prestações de Serviços" (pageId 758506302).

| # | Cadastro | Caminho | O que amarra |
|---|---|---|---|
| 1 | Código de serviço (tabela genérica **60**) | SIGACFG > Base de Dados > Dicionário > Tabelas Genéricas | Código municipal do serviço. Para usar a consulta padrão na MATA943, o campo `CIO_CODIGO` precisa da consulta **CCQ** |
| 2 | **Produto** | Livros Fiscais > Cadastros > Produtos | Código de serviço do ISS no produto (`B1_CODISS`) |
| 3 | **Tributo** (F2E) | Regras Fiscais > Cadastros > Tributo | ISS, esfera 3 Municipal, espécie 1 Imposto, **Id. Tributo** = vínculo com o ISS do legado |
| 4 | **Regras de Códigos de Prestação de Serviço** (CIT lei complementar / CIY município) | Regras Fiscais > Cadastros | Código de serviço + tributo ISS + **alíquota padrão** + **alíquota específica por município** (UF, código IBGE). A específica tem prioridade. É daqui que sai o `I:ALQ_SERVICO` |
| 5 | **Perfil de produto** (F24/F25) | Perfis > Perfil de Produto | Quais produtos entram no cálculo |
| 6 | **Perfil de operação** (F23/F26) | Perfis > Perfil de Operação | CFOPs + tipos de operação + aba **Código de Serviço** (`CIO_CODISS`): direciona a regra só para aquele serviço |
| 7 | **Perfil de participante** (F22) | Perfis > Perfil de Participante | Clientes (saída) ou fornecedores (entrada) |
| 8 | **Perfil de origem/destino** (F21) | Perfis > Perfil de Origem/Destino | UFs de origem e destino |
| 9 | **Regra de base** (F27) e **de alíquota** (F28) | Regra de Cálculo Documento Fiscal | Alíquota do ISS: origem **6 Fórmula manual** com `I:ALQ_SERVICO` |
| 10 | **Regra de escrituração** (CJ2) | Regra de Cálculo Documento Fiscal > Regra de Escrituração | Incidência (1 Tributado), **Total da nota** (1 sem ação; 3 subtrai do total e da duplicata quando retido), tabela CST e CST |
| 11 | **Regra de cálculo** (F2B) | Regra de Cálculo - Documentos Fiscais | Um por imposto: tributo, vigência, base, alíquota, regra financeira (opcional), arredondamento, mínimo/máximo, apuração, escrituração e os **quatro perfis** |

Pontos de atenção:
- A documentação não diz se a TES precisa ter o ISS desligado. Testar: com regra ativa para o tributo de Id. Tributo ISS, conferir se o legado (`F4_ISS`) ainda calcula junto. Se calcular os dois, desligar na TES.
- Retenção do ISS (tomador) vai pela **regra financeira** e pelo "Total da nota" da escrituração, não pela TES.

## 5. Regra de cálculo – documento fiscal (F2B): recursos avançados

| Campo | Uso |
|---|---|
| `F2B_VIGINI` / `F2B_VIGFIM` | **Vigência.** Para mudança legal, criar regra nova com data inicial e encerrar a anterior; não editar |
| `F2B_RBASES` | **Base secundária** (base auxiliar para comparação) |
| `F2B_MAXMIN` + `F2B_RDBASE` | Usar o **maior** ou o **menor** valor entre a base principal e a auxiliar (ex.: pauta × MVA) |
| `F2B_VLRMIN` / `F2B_ACMIN` | **Valor mínimo do tributo** e o que fazer abaixo dele: `1` considera o mínimo, `2` zera, `3` não calcula. **Útil para o mínimo de retenção** (ex.: retenções federais abaixo do valor mínimo) |
| `F2B_VLRMAX` / `F2B_ACMAX` | **Valor máximo** e ação ao exceder (ex.: teto do INSS) |
| `F2B_TRBMAJ` | Tributo de **majoração** |
| `F2B_DEDDEP` / `F2B_DEDPRO` | Dedução por dependente e tabela progressiva (**IRPF**) |
| `F2B_RND` | `1` **arredonda** ou `2` **trunca**. Definir com o fiscal: centavos de diferença viram divergência no SPED |
| `F2B_CODESC` / `F2B_RAPUR` | Escrituração ou apuração. **Sem escrituração, valem o livro, o CST e o total da NF da TES** |
| `F2B_RFIN` | Regra financeira (títulos, retenção, RAD) |
| `F2B_STATUS` | `1` **Em teste** · `2` **Aprovada**. Usar "Em teste" na homologação e aprovar só depois da memória de cálculo conferida |

**Fórmula de cálculo (aba "Detalhamento da fórmula"):** por padrão, **Tributado = base × alíquota**, e **Isento** e **Outros** = base. Pode ser editada. Se usar "Limpar", **é preciso informar de novo** a regra de base e a de alíquota na aba de definição.

## 6. Receitas de fórmula (empresa de serviços)

Cada receita indica a técnica. Valores, alíquotas e enquadramentos **são exemplos a validar**.

| # | Situação | Regra de base | Regra de alíquota | Observações |
|---|---|---|---|---|
| F1 | **ISS normal** | Origem `01` (ou `10`), desconto `2` conforme o município | `06`: `I:ALQ_SERVICO` | Alíquota por serviço e município na regra de códigos de prestação de serviço |
| F2 | **ISS com dedução** (construção civil) | `11`: `O:TOTAL_ITEM - O:DEDUCAO_MATERIAIS - O:DEDUCAO_SUBEMPREITADA` | `06`: `I:ALQ_SERVICO` | Dedução conforme a lei do município |
| F3 | **INSS retido** (cessão de mão de obra) | `11`: `O:TOTAL_ITEM - O:DEDUCAO_INSS` (materiais e equipamentos discriminados) | `04`: `11` | Gera Reinf R-2010/R-2020. Teto mensal: o TDN atual usa duas bases (saldo do teto no mês × base do item, a menor) com `I:BASE_INSS_TRIB_MEN`, `I:INSS_TRIB_MEN` e `I:BC_INSS_OUTROS_ITENS` (este da expedição de nov/2026 ou 2610: conferir na 2510). Acumulados vêm dos títulos do Financeiro |
| F4 | **IRRF retido** (PJ prestadora) | Origem `03` ou `01` | `04`: alíquota do enquadramento (ex.: 1,5) | Mínimo de retenção: `F2B_VLRMIN` + `F2B_ACMIN` |
| F5 | **PIS / COFINS / CSLL retidos** | Mesma base do F4 | `04`: uma regra por contribuição (ex.: 0,65 / 3 / 1) | Mínimo conjunto: validar como tratar (momento da retenção: `MV_BX10925`) |
| F6 | **PIS/COFINS próprios** (receita de serviço) | `01`/`10`, com exclusões conforme o regime | `04`: alíquota do regime | Exclusões da base (ex.: ISS) dependem da tese adotada pela empresa: validar |
| F7 | **IRPF** (autônomo, tabela progressiva) | Origem `01`, ou o modelo 2026 do TDN: base simplificada `(VAL:<rendimento> + I:REND_TRIB_MEN + I:REND_TRIB_OUTROS_ITENS) - I:DED_SIMPL` e base normal (menos INSS e dependentes), com base auxiliar pela **menor** | `06`: `I:ALIQ_TAB_PROGRESSIVA` | `F2B_DEDPRO` e `F2B_DEDDEP`. Modelo 2026: expedição de fev/2026, tributo de rendimento com ID 000077, regra financeira obrigatória; não misturar modelos no mesmo mês |
| F8 | **CBS e IBS** (2026, informativos; **não usar em 2027**, ver F9) | `11`: `( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS ) - ( O:DESCONTO + VAL:<PIS> + VAL:<COFINS> + VAL:<ISS ou ICMS> )` | `04`: CBS `0,9` · IBS `0,1` | Os `VAL:` usam o **código da regra de cálculo** de PIS, COFINS e ISS/ICMS do cliente, que precisam existir antes. Exemplo oficial é de mercadoria (com ICMS). Para serviço, o TDN agora traz a base com `O:VAL_ISS_TRIBUTADO` (F9) |
| F9 | **CBS/IBS a partir de 2027** | Base do TDN "atualizada para 2027": `( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS + O:VAL_II + T:VAL:000063 ) - ( O:DESCONTO + O:VAL_ICM_TRIBUTADO + O:VAL_DIFAL + O:VAL_FECP + O:VAL_FCPDIF + O:VAL_ISS_TRIBUTADO )`, sem PIS/COFINS. Validar com o fiscal | `04`: novas alíquotas por vigência | Nova regra com `F2B_VIGINI = 01/01/2027`; escrituração com `CJ2_STOTNF = 6` (compõe total e duplicata) |
| F10 | **Redução de alíquota da reforma** (cClassTrib com % de redução) | Mesma base do F8 | `04` com `F28_REDALI`/`F28_REDADC`, ou perfil específico | A redução vem da classificação tributária (`CKB_PREDCB`/`CKB_PREDIB`): um perfil de produto por grupo de redução |
| F11 | **Base zero** (isento/não tributado) | `O:ZERO` | `O:ZERO` | Para escriturar como isento/outros sem cálculo (operando oficial "ZERO") |

## 7. Ordem de construção e dependências

```
1. Tributos (F2E) ──► 2. Perfis (F20–F26) ──► 3. Regras de códigos de serviço / NCM (índices I:)
        │
        ▼
4. Regras de base (F27) e de alíquota (F28) que NÃO dependem de outros tributos
        │
        ▼
5. Regras de cálculo (F2B) dos tributos "de baixo": ISS, ICMS, PIS, COFINS
        │
        ▼
6. Regras de base com fórmula que usa VAL:/BAS: desses tributos (ex.: CBS/IBS)
        │
        ▼
7. Regras de cálculo (F2B) dos tributos "de cima": CBS, IBS
        │
        ▼
8. Escrituração (CJ2) e regra financeira ─► status "Em teste" ─► conferência ─► "Aprovada"
```

## 8. Como validar uma fórmula (memória de cálculo)

1. **Planilha de memória de cálculo**, feita pelo fiscal: uma linha por cenário, com valores de entrada e o resultado esperado de base, alíquota e valor de cada tributo.
2. Regra em **"Em teste"** (`F2B_STATUS = 1`) na homologação.
3. Simular no **pedido de venda** (`MATA410`, aba de impostos) antes de gerar a nota. O cálculo do Configurador aparece já no pedido.
4. Emitir a nota e conferir no relatório **"Listagem de Conferência de Tributos"** (`FISSV022`) ou, pelo TDN, no `FISS173` e no `FISR160`.
5. Bateu com a planilha em todos os cenários (incluindo arredondamento, mínimo e máximo)? Mudar para **"Aprovada"**.
6. Rodar o `auditar_configurador.sql` (Seção 9) antes de levar para produção.

## 9. Auditoria da configuração (`auditar_configurador.sql`)

| # | Verifica |
|---|---|
| C01 | Todas as regras de cálculo: tributo, vigência, base, alíquota, perfis, escrituração, arredondamento, status |
| C02 | Regras de base com **valor de origem que será descontinuado** |
| C03 | Regras de alíquota com **valor de origem que será descontinuado** |
| C04 | Regras de cálculo **sem escrituração** (cairão na TES) |
| C05 | Regras **"Em teste"** ou sem status |
| C06 | **Vigências sobrepostas** para o mesmo tributo e os mesmos perfis |
| C07 | Todas as fórmulas, para revisar contra a memória de cálculo |
| C08 | Tributos cadastrados **sem nenhuma regra** |

**Na configuração de exemplo do ambiente local**, a auditoria já mostra:
- regras de alíquota com códigos de origem que serão retirados;
- regras sem escrituração;
- nenhuma regra marcada como aprovada.

É o tipo de achado que se leva ao cliente numa revitalização.

## 10. Armadilhas

| Sintoma | Causa | Solução |
|---|---|---|
| Base errada em tributo que depende de outro | Regra referenciada (`VAL:`/`BAS:`) criada depois, ou código errado na fórmula | Seguir a ordem da Seção 7; conferir o código da regra de cálculo |
| Regra para de funcionar numa atualização | Valor de origem fora da lista recomendada (será retirado) | C02/C03: migrar para `11`/`06` (fórmula) ou para os códigos recomendados |
| Diferença de centavos no SPED | Arredondar × truncar diferente do esperado | Definir `F2B_RND` com o fiscal e testar |
| Retenção abaixo do mínimo sendo descontada | Mínimo não configurado | `F2B_VLRMIN` + `F2B_ACMIN` |
| Uma regra de alíquota por município (centenas de regras) | Alíquota manual para algo que varia | Alíquota `06` com `I:ALQ_SERVICO` e a tabela de códigos de serviço |
| Fórmula sumiu | Usou "Limpar" na fórmula de cálculo | Informar de novo a base e a alíquota na aba de definição |
| Livro, CST ou total da NF errados | Regra sem escrituração usando a TES (C04) | Criar a regra de escrituração (`CJ2`) |
| Tributo calculado em dobro | Mesmo tributo pela TES e pelo Configurador | Uma fonte por tributo |
| Mudança legal perdeu o histórico | Regra vigente editada | Nova regra com vigência (C06 confere a sobreposição) |
