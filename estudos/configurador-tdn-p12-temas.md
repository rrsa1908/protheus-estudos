# Configurador de Tributos no TDN (índice P12): o que cada tema diz e como usamos

Versão 1 · 22/12/2026 · **Documento interno**. Base de estudo da reforma: complementa [`configurador-tributos-reforma.md`](configurador-tributos-reforma.md), [`configurador-tributos-formulas.md`](configurador-tributos-formulas.md), [`configurador-operandos-catalogo.md`](configurador-operandos-catalogo.md) e [`compras-governamentais-ibs-cbs-2027.md`](compras-governamentais-ibs-cbs-2027.md).

**Fonte:** índice [CFGTRIB - Configurador de Tributos - P12](https://tdn.totvs.com/display/public/PROT/CFGTRIB+-+Configurador+de+Tributos+-+P12) (29 temas) e as páginas de cada tema, lidas pelo Chrome em 22/12/2026. Resumo com as nossas palavras. Os exemplos do TDN ilustram a técnica: o enquadramento de cada cliente é validado com o fiscal dele.

> **Leitura incompleta.** O TDN bloqueou o acesso por excesso de requisições (Cloudflare 1015) no meio da leitura. A seção 4 lista o que falta. Ao retomar: **uma página por vez, com pausa entre os acessos**.

---

## 1. Mapa dos 29 temas

| # | Tema (pageId) | Situação | O que traz | Onde entra no nosso trabalho |
|---|---|---|---|---|
| 1 | Central de Diagnóstico: Reforma – Configurações Mínimas (1027814147) | Lido | Semáforo por filial para IBS (000060) e CBS (000062) | Checklist antes de testar e na virada (seção 2.1) |
| 2 | Adequação aos códigos cClassTrib do IBS, CBS e IS (962623217) | Lido | Tabela CKB por CSV, campos novos da CJ2/CJ3 | Escrituração de toda regra de CBS/IBS (seção 2.2) |
| 3 | Ajustes de Lançamento (822223872) | Lido em parte | CJ9/CJA: CAT 66, ICMS complementar, frete pauta, Fundo RS | Pouco uso em serviços |
| 4 | Boas Práticas – Guia de Utilização (825324804) | Lido | Poucos perfis, TODOS quando possível; regras de cálculo | Desenho das regras |
| 5 | Cadastro de Mensagens no Documento Fiscal (1013641171) | **Não lido** | FISA178, CJ8 (visto só pelo manual principal) | Mensagens legais na nota |
| 6 | Cadastro e Apuração Código IPM (979039175) | **Não lido** | — | Repasse de ICMS a municípios |
| 7 | Cálculos no Configurador (676039354) | Índice + páginas de serviço e reforma | ~80 exemplos de cálculo | Seção 3 |
| 8 | Campos da TES descontinuados (906853167) | Sem versão publicada | — | — |
| 9 | Campos que Permanecem no TES (928965724) | Lido (em construção) | Campos da SF4 que seguem valendo | Seção 2.6 |
| 10 | Catálogo de operandos (1156006165) | Lido | 106 operandos | `configurador-operandos-catalogo.md` |
| 11 | Compartilhamento de Tabelas (1023298086) | Lido | Regras de modo exclusivo × compartilhado | Seção 2.7 |
| 12 | Compra Governamental (1096322840) | Página principal lida | Redução adicional multiplicativa | Seção 2.4 |
| 13 | Configurador de Tributos – manual (673784037) | Lido | Manual completo da rotina | Seção 2.8 |
| 14 | Crédito Presumido de IBS e CBS (1016682375) | Lido | CJN, CK5, `CCREDPRES` | Seção 2.5 |
| 15 | Dados Adicionais (945397604) | Lido | Marcadores CK2–CK5 (release 2510) | Seção 2.4 |
| 16 | Desligamento Automático de PIS/COFINS (1103673321) | Lido | `MV_DESPICO`, `F2B_VIGFIM`, Altera Regra em Lote | `configurador-tributos-reforma.md` §6.5 |
| 17 | Detalhamento dos operandos (1148131358) | Índice + operandos de serviço | 100 páginas de operando | Catálogo de operandos |
| 18 | Guia Prático (966220651) | Lido em parte | Introdução, acesso, estrutura | Treinamento do usuário |
| 19 | Indicadores da Operação – IndOp (1016684365) | **Não lido** | — | Reforma (operações com bens imóveis, NFS-e) |
| 20 | Integração dos tributos legados (960010301) | **Não lido** | — | Cliente misto TES + Configurador |
| 21 | Mecanismo de aprovação de regra (942068847) | Lido | Em teste × Aprovada | Seção 2.3 |
| 22 | Otimizador de Perfis – Participantes (1018572961) | Lido | Perfil alimentado por filtro | Seção 2.9 |
| 23 | Otimizador de Perfis – Produtos (1027813812) | Lido em parte | Idem para produtos (ex.: `B1_TIPO = SV`) | Seção 2.9 |
| 24 | Perfil de Operação – Política do Tributo (1070065237) | Lido | CI6/CI7: tratar nota vinculada (retorno simbólico) | Seção 2.10 |
| 25 | Perguntas e Respostas (832656809) | Lido | 14 respostas práticas | Seção 2.6 |
| 26 | Simulador Comparativo (941258217) | Lido em parte | Nota real × simulação | Seção 2.11 |
| 27 | Simulador de Operação (877863294) | Lido | Simula sem nota; `MV_INITES` muda a base | Seção 2.11 |
| 28 | Tributos da TES consumidos pelo Configurador (1150166001) | Lido | Configurador recebe o valor da TES | Seção 2.6 |
| 29 | Migrador do Configurador (1159635067) | Sem versão publicada | — | Acompanhar |

## 2. O que muda a nossa prática

### 2.1 Central de Diagnóstico (antes de qualquer teste)
Roda **por filial logada** e só dá OK para IBS e CBS se as três condições forem atendidas:
1. existe regra de cálculo ligada ao ID 000060 (IBS) ou 000062 (CBS) **nesta filial** (regra só na Matriz não vale para a filial);
2. a regra está **"2 – Aprovada"** ("1 – Em teste" não calcula nas notas);
3. a regra aponta para uma escrituração (CJ2) **com cClassTrib preenchido**.

O painel não se atualiza sozinho: depois de corrigir, clicar em **Atualizar**. Se continuar vermelho, conferir a filial da gravação e se a vigência cobre a data.

### 2.2 cClassTrib na escrituração
- Tabela **CKB** importada só de **CSV** (Outras Ações > Importar Tabela). Colunas obrigatórias: CST-IBS/CBS, descrição do CST, cClassTrib e descrição.
- Na CJ2: `CJ2_CSTCCT` (cClassTrib, 6 posições), `CJ2_CCTVIG` (vigência), `CJ2_CCT` (3 últimos dígitos), `CJ2_DESCCT`. Preenchido o cClassTrib, os campos de CST legado (`CJ2_CSTCAB`, `CJ2_CST`, `CJ2_CSTDEV`) ficam bloqueados: **não dá para usar as duas formas na mesma regra**.
- Na nota: `CJ3_CST` + `CJ3_CCT` formam o cClassTrib completo, preenchidos sozinhos.
- Release 2410 ou anterior: UPDDISTR com o diferencial (SDFBRA.txt) da expedição contínua.

### 2.3 Aprovação de regra (release 2510)
- Regra nova nasce "Em teste" e só entra no **Simulador**. Aprovada, **não volta** para teste.
- Aprovar pelo campo Status ou em Outras Ações > Aprovação de Regras.
- **Regras encadeadas** (uma usa a outra na fórmula) são aprovadas juntas. Aprovar só uma quebra o cálculo.
- O teste em homologação continua sendo por pedido de venda: a regra precisa estar Aprovada para o pedido calcular. "Em teste" serve para o Simulador.

### 2.4 Compra governamental e dados adicionais (release 2510)
- O TDN trata a compra governamental como uma **segunda redução de alíquota, multiplicativa**: alíquota efetiva = alíquota × (1 − redução genérica) × (1 − redução adicional). Exemplo do TDN: 10% com 40% de redução genérica e 5% de redução adicional dá 5,70%.
- Configuração: dado adicional **`COMPRA_GOV`** no Perfil de Operação (FISA165, aba Dados Adicionais de Operação) + campo **`F28_REDADC`** (% de redução adicional) na Regra de Alíquota + Regra de Cálculo que liga os dois. O percentual vai para `CJ3_REDADC` na nota.
- Sem `COMPRA_GOV` no perfil, a redução adicional é ignorada.
- Dados adicionais (tabelas CK2–CK5) são marcadores para arquivos magnéticos e escrituração: **sozinhos não mudam o cálculo**. Quem muda é o `F28_REDADC`.
- A página principal não cita `AI0_ENTGOV` nem `tpEnteGov`. Ler a página "Ente Governamental" para saber como os dois mecanismos se combinam (seção 4).
- Diferença para o `F28_REDALI` (redução genérica): ver `configurador-operandos-catalogo.md` §3.3 (o campo recebe o percentual de **redução**; fator 1 − x/100).

### 2.5 Crédito presumido de IBS/CBS
- Tabela **CJN** (código de crédito presumido), cadastro manual ou CSV em **ANSI** com as colunas cCredPres, dIniVig e dFimVig.
- Na Regra de Cálculo, aba Dados Adicionais de Cálculo (**CK5**): código `CCREDPRES`.
- Mesmo pré-requisito de UPDDISTR da seção 2.2 para release 2410 ou anterior.

### 2.6 TES × Configurador
- **O cálculo pela TES continua disponível em 2027** (resposta da TOTVS). Não é obrigatório migrar tudo. A migração total para o Configurador está prevista para a **12.1.2610**. Os tributos novos da reforma são só pelo Configurador.
- **Direção da dependência:** tributo calculado pela TES **não pode** depender de tributo do Configurador. Exemplos: o IBS/CBS não entra na base de ICMS/ISS calculados pela TES; se o ICMS sai da base do PIS/COFINS, os três têm de estar no Configurador.
- **Configurador consumindo a TES:** base com `O:BASE_ISS`, alíquota `O:ALIQ_ISS`, fórmula `O:VAL_ISS` e tributo com ID TOTVS. O ISS da TES é suprimido e passa a aparecer no tributo do Configurador. O valor vem da **primeira** execução: trocar a TES na tela depois não recalcula.
- Tributo nas duas fontes: o Configurador **sobrescreve** a TES.
- CST: a nota grava o CST do Configurador só se a escrituração tiver CST. Senão vale o da TES.
- Campos da SF4 que continuam valendo como integração: `F4_DUPLIC`, `F4_ESTOQUE`, `F4_CF`, `F4_TEXTO`, `F4_PODER3`, `F4_NATOPNF` (NFS-e), `F4_TNATREC`/`F4_CNATREC` e outros.
- Títulos e guias gerados pelo Configurador começam com **TG** na numeração.
- Privilégio: liberar o FISA170 **e** cada rotina interna usada (FISA168, FISA160B etc.).

### 2.7 Compartilhamento de tabelas (decidir antes de cadastrar em mais de uma filial)
- F20 a F26 **sempre no mesmo modo**.
- A CIO (código de serviço do perfil de operação) pode ser compartilhada com perfis exclusivos, mas **nunca exclusiva com perfis compartilhados** (combinação proibida).
- SX5 (tabelas 12 e S0) acompanha o modo das demais.
- F2D, F2F, F2H–F2M e CJ3 não podem mudar de modo depois do uso.

### 2.8 Manual principal: o que não tínhamos
- Menu: **SIGAFIS (09) > Atualizações > Facilitadores > Configurador de Tributos**.
- **Carga automática CBS/IBS 2026** (Regra de Cálculo > Outras Ações > Carga Regras de Cálculo CBS/IBS): cria na filial logada o perfil TPP001, a base TB0001, as alíquotas TA0001 (0,9%) e TA0002 (0,1%) e as regras TR0001 (CBSFED) e TR0002 (IBSEST), com vigência 2026 e status Em teste. Os prefixos TPP, TB, TA e TR ficam reservados. **Não serve para 2027**: a base TB0001 subtrai PIS e COFINS.
- **Operando `T:`** (expedição de abril/2026): referencia o tributo pelo **ID TOTVS** e não pelo código local, por exemplo `T:VAL:000062` (CBS) e `T:VAL:000060` (IBS). A mesma fórmula funciona em qualquer cliente. A fórmula de um tributo não pode citar o próprio ID. Dependência circular gera erro.
- **IDs TOTVS da reforma:** 000060 IBS estadual, 000061 IBS municipal, 000062 CBS, 000063 IS, 000077 rendimento tributável (IRPF 2026).
- **Limitações da regra** (`F2B_TPREGR`, `F2B_VLRMIN`/`F2B_VLRMAX`, `F2B_ACMIN`/`F2B_ACMAX`: 1 considera o limite, 2 zera, 3 não calcula).
- Regra financeira só para retenção ou recolhimento na emissão. Não usar junto com regra de apuração, senão recolhe duas vezes.
- Relatórios citados: **FISS173** (tributos genéricos por documento), **FISR160** (conferência da escrituração), **FISR160A** (conferência da apuração), FISR161.
- Tabelas auxiliares: CIN = **cadastro de fórmulas**, CIT = tributo × regra, CIX = cabeçalho do ISS, CIY = alíquota do ISS por município.
- Devolução de nota do Configurador: não passa pelos perfis. Usa a **versão da regra vigente na data da nota original** e espelha a operação.

### 2.9 Otimizador de perfis
- Perfil de participante ou de produto alimentado por **filtro salvo** (ex.: `B1_TIPO = SV` para todos os serviços). O cadastro que passa a atender ou deixa de atender ao filtro entra ou sai do perfil sozinho.
- Menu: Facilitadores > Gestor de Tributos (item `CALLCONFIG` no SIGACFG). Exige cadastro de cliente em MVC (não funciona com o MATA030). Filtros (CKJ/CKK) com o mesmo compartilhamento dos perfis.
- Conferir quantos cadastros o filtro trouxe antes de salvar.

### 2.10 Política do tributo para nota vinculada
Aba "Pol. Tributo" do Perfil de Operação (CI6/CI7): para um tipo de nota vinculada (ex.: B = beneficiamento), define por tributo um modo (1 = zerar) e a vigência. Resolve o retorno simbólico sem customização.

### 2.11 Simuladores
- **Simulador de Operação** (fev/2025): simula entrada ou saída sem nota e sem TES. O parâmetro **`MV_INITES`** muda a base de IBS/CBS: com `.F.` a TES em memória calcula ICMS/IPI e eles saem da base; com `.T.` não calcula. Definir antes de comparar valores.
- **Simulador Comparativo** (jun/2025): compara uma nota já lançada com a simulação, com opção de incluir regras em teste. Serve para testar regra de 2027 contra notas de 2026.
- Os dois **complementam** o teste por pedido de venda e não o substituem.

## 3. Cálculos: serviços e reforma

| Tema | Pontos práticos |
|---|---|
| **Base do IBS/CBS "atualizada para 2027"** | `( O:VAL_MERCADORIA + O:FRETE + O:SEGURO + O:DESPESAS + O:VAL_II + T:VAL:000063 ) - ( O:DESCONTO + O:VAL_ICM_TRIBUTADO + O:VAL_DIFAL + O:VAL_FECP + O:VAL_FCPDIF + O:VAL_ISS_TRIBUTADO )`: **sem PIS/COFINS**, com IS (000063) e ISS tributado. Para serviço, o termo que importa é o `O:VAL_ISS_TRIBUTADO` |
| **IBS/CBS na base do ICMS/ISS** | O TDN diz que **não há memória de cálculo oficial**: não aplicar sem parecer do fiscal e, se preciso, consulta à SEFAZ. Até lá, manter a configuração atual. Para ICMS-ST e redução de base, só com o Configurador integral |
| **ISS por código de serviço** | Tabela genérica 60; código no produto (`B1_CODISS`) e na aba Código de Serviço do perfil de operação. Alíquota padrão do código de serviço funciona como o `MV_ALIQISS` quando não há alíquota do município |
| **Retenções em serviço** (758506302) | Exemplo com INSS, IRRF, ISS, PIS, COFINS e CSLL sem data e com erro na soma do IRRF. **Não usar como modelo para 2027** (PIS/COFINS extintos) |
| **INSS com teto mensal** | Método novo: duas bases (saldo do teto no mês × base do item) e o menor valor, com `I:BC_INSS_OUTROS_ITENS` para notas com vários itens. O operando depende da expedição de **nov/2026** ou da 2610: conferir na 2510 do cliente. Acumulados vêm dos títulos do Financeiro (regra financeira com regra de retenção) |
| **IRRF de PF (tabela progressiva 2026)** | Base simplificada (`- I:DED_SIMPL`) e base normal (menos INSS e dependentes); base auxiliar com a **menor** das duas. Pré-requisito: expedição de fev/2026. **Não misturar** o modelo antigo com o novo no mesmo mês. Regra financeira obrigatória |
| **Operandos de integração** | `O:BASE_INTEGRACAO`, `O:ALIQUOTA_INTEGRACAO`, `O:VALOR_INTEGRACAO` recebem o imposto já calculado por outro módulo (EIC, jurídico). Exige ID TOTVS e escrituração com `CJ2_INCIDE = 8` |
| **Complemento de ICMS com IBS/CBS** | Tipo de operação H, base `O:ZERO`, alíquotas de IBS/CBS zero e CST do ICMS |

## 4. Pendências da leitura (retomar com pausa entre acessos)

> **23/12/2026:** a leitura integral do TDN do Fiscal cobriu os itens 1, 3, 4 e 5 (IndOp, IPM, Mensagens e o checklist de compra governamental da FAQ 1139409284) e as partes do INSS com teto (1136718749). Ver `estudos/fiscal-protheus12-tdn.md` §5.3 e §5.4. Continuam abertos o item 2 (integração dos tributos legados, 960010301), o `CI7_MODO`, o fim do Simulador Comparativo e a página própria do Ente Governamental.

1. Indicadores da Operação – IndOp (1016684365).
2. Integração dos tributos legados (960010301).
3. Cadastro e Apuração Código IPM (979039175).
4. Cadastro de Mensagens no Documento Fiscal (1013641171).
5. Subpáginas da Compra Governamental e a página **Ente Governamental** (como `AI0_ENTGOV`/`tpEnteGov` se combinam com `COMPRA_GOV` + `F28_REDADC`).
6. Trechos cortados: `CI7_MODO` além de "1 = Zerar", fim do Simulador Comparativo, partes do INSS com teto.
7. Páginas de Cálculos de ICMS/ST/ZFM: só os títulos (fora do foco em serviços).

## 5. Pontos a conferir no dicionário (SQL Server local estava parado em 22/12/2026)

| Ponto | Por que |
|---|---|
| Onde fica a alíquota padrão do ISS: CIT ou CIX | O manual principal diz CIT = tributo × regra e CIX = cabeçalho do ISS. A página do operando `ALQ_SERVICO` diz que a alíquota padrão vem da CIT (registros de lei complementar) |
| `BAS:`/`ALQ:`/`VAL:` usam o código do **tributo** ou da **regra** | Os exemplos do TDN usam códigos de tributo (`VAL:RENDME`, `VAL:INSS01`). O estudo de fórmulas diz código da regra (F2B) |
| `F2B_RDBASE` × `F2B_RBASES` | O TDN cita `F2B_RBASES` + `F2B_MAXMIN` para a base auxiliar |
| `F28_REDADC`, `CJ3_REDADC`, `CJ2_CSTCCT`, `CJ3_CCT`, CK2–CK5, CI6/CI7 | Conferir se existem na 2510 local |
| `I:BC_INSS_OUTROS_ITENS` | Conferir na CIN990 se já existe na 2510 |

Consulta (só leitura): `SELECT X3_ARQUIVO, X3_CAMPO, X3_TITULO FROM SX3990 WHERE D_E_L_E_T_=' ' AND X3_CAMPO IN ('F28_REDADC','CJ3_REDADC','CJ2_CSTCCT','CJ3_CCT','F2B_RDBASE','F2B_RBASES')`.
