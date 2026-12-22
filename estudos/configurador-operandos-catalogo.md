# Configurador de Tributos: catálogo de operandos e uso no nosso trabalho

Versão 1 · 22/12/2026 · **Documento interno**. Complementa [`configurador-tributos-formulas.md`](configurador-tributos-formulas.md) (gramática das fórmulas) e [`configurador-tributos-reforma.md`](configurador-tributos-reforma.md).

**Fonte:** TDN [CFGTRIB - Catálogo de operandos do Configurador de Tributos](https://tdn.totvs.com/pages/releaseview.action?pageId=1156006165), lida no Chrome em 22/12/2026, e as páginas individuais de `TOTAL_ITEM`, `VAL_DUPLICATA`, `ZERO`, `ALQ_SERVICO`, `PERC_REDUCAO_ALIQ`, `PERC_REDUCAO_BASE`, `VAL_MANUAL_MAX` e `REND_TRIB_OUTROS_ITENS`. O texto abaixo resume o TDN com as nossas palavras. Ele não é cópia.

> **Aviso:** os exemplos mostram a técnica. O enquadramento (base, alíquota, redução, retenção) é validado com o fiscal ou o contador de cada cliente.

---

## 1. O que é a página

É o índice oficial dos **operandos** que podem entrar nas fórmulas do Configurador de Tributos (FISA170). Cada linha traz o nome, uma frase sobre o que ele devolve e o link para uma página própria. A página própria tem sempre o mesmo formato:

| Seção da página do operando | O que traz | Para que nos serve |
|---|---|---|
| 01. Visão geral | Prefixo (`O:` ou `I:`), origem do valor, tipo de retorno, onde pode ser usado, **equivalente fora da fórmula** (código do Valor de Origem) | Saber se dá para usar o código de origem recomendado em vez de fórmula manual |
| 02. Descrição | Comportamento, valor devolvido em cada situação, cuidados | Entender resultados inesperados no teste |
| 03. Exemplo | Parametrização e cálculo numérico | Montar o caso de teste antes de pedir teste ao cliente |
| 04. Referência | Links das páginas de boas práticas e de "como fazer" | Achar a documentação do caso |

São **106 operandos** no catálogo, somando os `O:` (valores do documento) e os `I:` (índices que vêm de cadastros). O catálogo **não** lista os prefixos que apontam para outras regras (`B:`, `A:`, `BAS:`, `ALQ:`, `VAL:`, `ISE:`, `OUT:`, `DIF:`). Esses estão na seção 2.1 de `configurador-tributos-formulas.md`.

**O catálogo não tem operando próprio de CBS ou IBS.** Na reforma, a CBS e o IBS são tributos do próprio Configurador. Uma fórmula que precise do valor deles usa `VAL:<código da regra>`. As reduções da reforma entram por `I:PERC_REDUCAO_ALIQ` (seção 3.3).

## 2. Como o catálogo entra no nosso fluxo

| Momento | Uso do catálogo |
|---|---|
| Desenho da regra | Antes de escrever fórmula manual (origem `11` na base, `06` na alíquota), conferir se o operando tem **equivalente fora da fórmula**. Se tiver, usar o código de origem recomendado (`01`, `02`, `03`, `08`, `09`, `10` na base). |
| Revisão de regra existente | Ler a fórmula gravada e conferir cada operando no catálogo: de onde vem o valor e se depende de outro tributo. |
| Teste por pedido de venda | Reproduzir no papel o exemplo numérico da página do operando e comparar com a planilha financeira do pedido. |
| Diferença de valor | Ver na seção 02 da página do operando os "pontos de atenção" (por exemplo, `VAL_DUPLICATA` depende da geração de duplicatas). |
| Auditoria | `tools/diagnostico/auditar_configurador.sql` lista as fórmulas. Os operandos que aparecem lá devem estar no catálogo. |

## 3. Os operandos que mais usamos (empresa de serviços e reforma)

### 3.1 Valor de partida da base

| Operando | O que devolve | Equivalente fora da fórmula | Atenção |
|---|---|---|---|
| `O:VAL_MERCADORIA` | Valor bruto do item | Origem `01` | Para serviço, é o valor do serviço |
| `O:QUANTIDADE` | Quantidade do item | Origem `02` | Pauta por unidade |
| `O:VAL_CONTABIL` | Valor contábil do item (mercadoria + frete + seguro + despesas + impostos incidentes) | Origem `03` | Inclui impostos por fora: não serve como base de CBS/IBS sem ajuste |
| `O:VAL_DUPLICATA` | Parcela do item que compõe as duplicatas | Origem `09` | **Depende da geração das duplicatas.** TES que não gera financeiro devolve zero |
| `O:TOTAL_ITEM` | Valor total do item com adicionais | Origem `10` | Não substitui a composição por operandos quando a operação pede tratamento específico (desconto, frete) |
| `O:FRETE`, `O:SEGURO`, `O:DESPESAS`, `O:DESCONTO` | Acessórios rateados no item | Campos de adição/dedução da regra de base | Para serviço, quase sempre zero |

### 3.2 ISS e retenções de serviço

| Operando | Uso |
|---|---|
| `I:ALQ_SERVICO` | Alíquota do ISS. Busca primeiro a alíquota do **município** (tabela `CIY`) para o código de serviço, a UF e o município do serviço. Sem ela, vale a alíquota padrão da **lei complementar** (tabela `CIT`). Na fórmula de alíquota devolve o percentual cheio (5). Na fórmula de base ou de valor devolve já dividido por 100 (0,05). **Não dividir de novo.** O item precisa ter o código ISS. O município é o do local de execução, quando aplicável, ou o do prestador. |
| `O:VAL_ISS`, `O:VAL_ISS_TRIBUTADO` | Valor do ISS e parcela tributada no livro. Usado para tirar o ISS da base da CBS/IBS. |
| `O:DEDUCAO_MATERIAIS`, `O:DEDUCAO_SUBEMPREITADA` | Deduções da base do ISS (construção civil) |
| `O:DEDUCAO_INSS`, `O:DEDUCAO_INSS_SUB` | Deduções da base de retenção do INSS |
| `O:ALQ_SIMPLES_NACIONAL_ISS` | Alíquota efetiva do ISS no Simples Nacional |
| `O:VAL_MANUAL_MAX`, `O:VAL_MANUAL_MIN` | Teto e piso informados na **regra de limitação** do tributo (`F2B_VLRMAX`, `F2B_VLRMIN`). Só ficam editáveis com Tipo de Regra e Regra para Limitação = `O:VAL_MANUAL`. A ação ao passar do teto (usar o teto, zerar, não calcular) é da regra de limitação. |
| `O:ALQ_CPRB`, `O:VAL_CPRB` | CPRB (desoneração da folha) |

### 3.3 Reduções, zero e reforma tributária

| Operando | O que devolve | Como entra na fórmula |
|---|---|---|
| **`I:PERC_REDUCAO_ALIQ`** | Fator **1 − (percentual de redução / 100)**. Redução 60 → 0,40. Sem redução → 1 | Automático na regra de alíquota (FISA162) quando `F28_REDALI` > 0: `( 0,9 * I:PERC_REDUCAO_ALIQ )`, `( I:ALIQ_NCM * I:PERC_REDUCAO_ALIQ )`. Só na release **12.1.2510** ou superior |
| `I:PERC_REDUCAO_BASE` | Fator 1 − (redução da base / 100). Redução 51,11 → 0,4889 | Automático na regra de base (FISA161) quando `F27_REDBAS` > 0. Tipo de redução `1` reduz antes das adições, `2` depois |
| `O:ZERO` | Constante zero, **com marcação de "calculado com valor zero"** | Manual, ou automático quando a alíquota é informada manualmente, percentual, com valor 0 |
| `I:PERC_DIFERIMENTO` | Percentual de diferimento | Regra por NCM |
| `I:MAJORACAO`, `I:INDICE_AUXILIAR_MAJORACAO` | Majoração de alíquota | Regra por NCM |

Três regras práticas que saem dessas páginas:

1. **O campo `F28_REDALI` recebe o percentual de redução, não a parte que fica.** O sistema converte sozinho em fator (1 − x/100). Quem digita a parte que fica inverte o redutor. Exemplo: alíquota cheia 10,50 com `F28_REDALI` = 39,70 dá 10,50 × 0,603 = 6,3315%. Com `F28_REDALI` = 60,30 dá 10,50 × 0,397 = 4,1685%. Antes de gravar, confirmar com o fiscal do cliente se o número da lei é a redução ou a parcela aplicada.
2. **Coerência campo × fórmula:** se a fórmula manual não tem o operando e o percentual está preenchido, o sistema zera o percentual. Se a fórmula tem o operando e o percentual está zerado, o sistema não grava. Isso vale para `PERC_REDUCAO_ALIQ` (origens 06, 08, 09) e `PERC_REDUCAO_BASE`.
3. **No livro fiscal vai a alíquota (ou base) original, sem redução.** O sistema calcula de novo com fator 1. Na conferência do XML e do livro, não estranhar a alíquota cheia ao lado do valor reduzido.

**`O:ZERO` x número 0:** com `O:ZERO` o tributo é gravado na `F2D` mesmo zerado, conta como calculado nas validações e é escriturado conforme a regra de escrituração (CST, cClassTrib). Com o número 0 o tributo zerado pode ser descartado do documento. Usar `O:ZERO` quando o tributo precisa aparecer zerado (isento, não tributado, alíquota zero, IBS zerado na transição). Se o tributo **não** deve ser calculado, ajustar perfis e regras, e não zerar a fórmula.

### 3.4 IRRF de pessoa física (tabela progressiva de 2026)

Conjunto novo para o IRPF de 2026, em que a faixa depende do rendimento do mês inteiro:

| Operando | O que devolve |
|---|---|
| `I:REND_TRIB_OUTROS_ITENS` | Rendimento tributável já calculado nos **outros itens do mesmo documento**. Vem de um tributo do Configurador com o **ID TOTVS 000077** (rendimento tributável). Sem esse tributo configurado, devolve 0 |
| `I:REND_TRIB_MEN` | Rendimento tributável de documentos anteriores do mês |
| `I:INSS_TRIB_MEN`, `I:INSS_OUTROS_ITENS`, `I:BASE_INSS_TRIB_MEN`, `I:IRRF_TRIB_MEN` | Acumulados de INSS e IRRF no mês |
| `I:ALIQ_TAB_PROGRESSIVA`, `I:DED_TAB_PROGRESSIVA`, `I:DED_DEPENDENTES`, `I:DED_SIMPL`, `I:DED_ADIC_TAB_PROG`, `I:FATOR_DED_ADIC_TAB_PROG`, `I:PROP_REND_TRIB` | Tabela progressiva, deduções e redução adicional |

Base de enquadramento típica: `VAL:<rendimento do item> + I:REND_TRIB_OUTROS_ITENS + I:REND_TRIB_MEN`. Só entram valores calculados pelo Configurador.

### 3.5 PIS/COFINS próprios: cuidado com 2027

`O:VAL_PS2` e `O:VAL_CF2` devolvem o PIS e a COFINS de apuração (o "2" separa das siglas de retenção). **PIS e COFINS estão extintos a partir de 01/01/2027** (ver `regras-de-trabalho.md`). Fórmula de 2027 em diante que use `VAL_PS2`, `VAL_CF2` ou `VAL:` de regra de PIS/COFINS é erro a corrigir. A base da CBS/IBS de 2027 não tem mais o desconto de PIS/COFINS.

## 4. Catálogo completo por grupo

Nomes como estão no TDN (o prefixo `O:` ou `I:` aparece em cada página individual).

| Grupo | Operandos |
|---|---|
| Valores do item | `VAL_MERCADORIA`, `QUANTIDADE`, `VAL_CONTABIL`, `VAL_DUPLICATA`, `TOTAL_ITEM`, `FRETE`, `SEGURO`, `DESPESAS`, `DESCONTO`, `VAL_FRETE_PAUTA`, `VLR_PEDAGIO`, `ZERO` |
| ICMS próprio | `BASE_ICMS`, `BASE_ORIG_ICMS`, `VAL_ICMS`, `VAL_ICM_TRIBUTADO`, `ALQ_ICMS`, `ICMS_DESONERADO`, `VAL_CRED_PRESU`, `ALQ_CREDPRESU` |
| ICMS ST e FECP | `ALQ_ICMSST`, `ICMS_RETIDO`, `VAL_FECP`, `VAL_FCPDIF`, `VAL_DIFAL`, `MVA`, `INDICE_AUXILIAR_MVA`, `PAUTA`, `BASE_ICMSST_REC_ANT`, `ALQ_ICMSST_REC_ANT`, `VLR_ICMSST_REC_ANT`, `BASE_FECP_REC_ANT`, `ALQ_FECP_REC_ANT`, `VLR_FECP_REC_ANT` |
| Última aquisição (ressarcimento/complemento de ST) | `CUSTO_ULT_AQUI`, `DESCONTO_ULT_AQUI`, `MVA_ULT_AQUI`, `QUANTIDADE_ULT_AQUI`, `VLR_UNITARIO_ULT_AQUI`, `VLR_ANTECIPACAO_ULT_AQUI`, `ICMS_ULT_AQUI`, `IND_AUXILIAR_FECP_ULT_AQUI`, `BASE_ICMS_ULT_AQUI`, `ALQ_ICMS_ULT_AQUI`, `BASE_ICMSST_ULT_AQUI`, `ALQ_ICMSST_ULT_AQUI`, `VLR_ICMSST_ULT_AQUI`, `BASE_FECP_ST_ULT_AQUI`, `ALQ_FECP_ST_ULT_AQUI`, `VLR_FECP_ST_ULT_AQUI`, `BASE_ICMSST_REC_ANT_ULT_AQUI`, `ALQ_ICMSST_REC_ANT_ULT_AQUI`, `VLR_ICMSST_REC_ANT_ULT_AQUI`, `BASE_FECP_REC_ANT_ULT_AQUI`, `ALQ_FECP_REC_ANT_ULT_AQUI`, `VLR_FECP_REC_ANT_ULT_AQUI`, `VLR_ICMS_ULT_AQUI_ESTRUTURA` |
| IPI e importação | `VAL_IPI_TRIBUTADO`, `BASE_IPI_TRANSFERENCIA`, `BASE_IPI_RASTRO_ORIG`, `VAL_II`, `ALIQ_NCM`, `MAJORACAO`, `INDICE_AUXILIAR_MAJORACAO` |
| PIS/COFINS (até 31/12/2026) | `VAL_PS2`, `VAL_CF2` |
| Zona Franca de Manaus | `DESC_ICMS_ZF`, `DESC_PIS_ZF`, `DESC_COF_ZF`, `DESC_TOTAL_ZF` |
| ISS e serviços | `VAL_ISS`, `VAL_ISS_TRIBUTADO`, `ALQ_SERVICO`, `DEDUCAO_SUBEMPREITADA`, `DEDUCAO_MATERIAIS`, `ALQ_SIMPLES_NACIONAL_ISS` |
| INSS e CPRB | `DEDUCAO_INSS`, `DEDUCAO_INSS_SUB`, `ALQ_CPRB`, `VAL_CPRB` |
| IRRF pessoa física | `ALIQ_TAB_PROGRESSIVA`, `DED_TAB_PROGRESSIVA`, `DED_DEPENDENTES`, `REND_TRIB_OUTROS_ITENS`, `REND_TRIB_MEN`, `BASE_INSS_TRIB_MEN`, `INSS_TRIB_MEN`, `INSS_OUTROS_ITENS`, `IRRF_TRIB_MEN`, `PROP_REND_TRIB`, `DED_SIMPL`, `DED_ADIC_TAB_PROG`, `FATOR_DED_ADIC_TAB_PROG` |
| Reduções e diferimento | `PERC_REDUCAO_BASE`, `PERC_REDUCAO_ALIQ`, `PERC_REDUCAO_ADC`, `PERC_DIFERIMENTO`, `INDICE_AUXILIAR_FCA` |
| Simples Nacional | `ALQ_SIMPLES_NACIONAL_ISS`, `ALQ_SIMPLES_NACIONAL_ICMS` |
| Limites e integração | `VAL_MANUAL_MAX`, `VAL_MANUAL_MIN`, `BASE_INTEGRACAO`, `ALIQUOTA_INTEGRACAO`, `VALOR_INTEGRACAO` |
| Segmento automotivo | `VLR_COMISSAO_VENDA_VEICULO`, `VLR_PRECO_SUGERIDO_VENDA_VEI` |

## 5. Checklist ao revisar uma fórmula

1. Cada operando da fórmula está no catálogo? Se não, é customizado ou foi descontinuado: perguntar antes de manter.
2. O operando tem código de origem equivalente? Preferir o código de origem a fórmula manual.
3. O operando depende de outro tributo ou de outro processo (duplicata, regra de limitação, tributo ID 000077)? Esse processo está configurado na operação testada?
4. Índice de alíquota (`I:ALQ_SERVICO`, `I:PERC_REDUCAO_ALIQ`) em fórmula de base ou de valor: lembrar que ele já vem dividido ou em fator. Não dividir por 100 de novo.
5. Redução: o número digitado é a **redução**? Conferir com um caso numérico (seção 3.3).
6. Tributo que deve aparecer zerado: a fórmula usa `O:ZERO` (e não `0`)?
7. Vigência 2027 em diante: nenhuma referência a PIS/COFINS (`VAL_PS2`, `VAL_CF2`, `VAL:` de PIS/COFINS).

## 6. Pendências

- Comparar o catálogo com a `CIN990` do ambiente local (`CIN_TREGRA` 0 e 9). O estudo de fórmulas registrou 63 operandos `O:` no local. Em 22/12/2026 o SQL Server local estava parado e a comparação não foi feita. Consulta: `SELECT CIN_TREGRA, CIN_CODIGO, CIN_DESCR FROM CIN990 WHERE D_E_L_E_T_=' ' AND CIN_TREGRA IN ('0','9') ORDER BY 1,2`.
- Ler as páginas individuais dos operandos que ainda não foram abertas, conforme a necessidade de cada cliente.
