# Plano de importação de dados: implantação e revitalização

Versão 1 · 01/12/2026 · **Documento interno** (método de consultoria).
Referência técnica: Protheus 12.1.2510. Rotinas conferidas nos menus; campos e chaves conferidos no dicionário (`SX2`/`SX3`) do ambiente local.

**Ferramentas** (pasta [`tools/migracao`](../tools/migracao)), todas **só leitura** no banco:
| Ferramenta | Para quê |
|---|---|
| `gerar_layout.ps1` | Gera, a partir do dicionário **de qualquer base**, a ficha de cada campo (tipo, tamanho, obrigatório, chave, opções, F3, validação, **integrações que usam o campo**) e os modelos de planilha (essencial e completo) |
| `validar_carga.sql` | Qualidade e integridade depois de cada carga: duplicidade de CNPJ, município IBGE inválido, conta ou centro de custo inexistente, título órfão, totais para conciliação |
| `simular_obrigacoes.sql` | Simulação de prontidão: mede se os campos que NF-e/NFS-e, SPED, EFD-Contribuições, Reinf, ECD e reforma exigem estão preenchidos **antes** da primeira entrega |
| `../diagnostico/o2c_servicos.sql` | Diagnóstico do ciclo O2C (para revitalização) |

> **Dados reais nunca vão para o repositório nem para os estudos.** As ferramentas leem a base e mostram o resultado; arquivos de carga e relatórios ficam com o cliente.

---

## 1. Princípios

1. **Carga pelas regras de negócio, nunca por `INSERT`.** Usar o MILE (adapter MVC ou ExecAuto) ou as rotinas padrão de importação. Gravação direta pula validações, gatilhos, integrações e o espelho do TAF.
2. **Layout nasce do dicionário do cliente**, não de planilha genérica. O `gerar_layout.ps1` lê o `SX3` daquela base, com os campos customizados dela.
3. **Mais que o obrigatório: o que as integrações usam.** O dicionário marca poucos campos como obrigatórios, mas NFS-e, SPED, Reinf e ECD exigem dezenas de outros. A coluna `integracoes` da ficha diz quem usa cada campo.
4. **Dono do dado em cada objeto.** A área de negócio responde pelo conteúdo; a consultoria, pelo formato e pela carga.
5. **Ensaiar antes de virar.** No mínimo três ensaios completos (Seção 7). Nenhum objeto entra na virada sem ter passado limpo no último ensaio.
6. **Conciliar sempre.** Toda carga termina com contagem e soma comparadas com a origem, e o dono assina.
7. **Rastreabilidade.** Guardar o código do legado em campo próprio (ou em tabela de de/para) para responder "de onde veio este registro?".
8. **Idempotência.** Poder rodar a carga de novo sem duplicar: preferir adapter MVC (inclui ou altera pela chave única) e chaves estáveis.

## 2. Implantação × revitalização

| | Implantação | Revitalização |
|---|---|---|
| Ponto de partida | Sistema legado (outro ERP, planilhas) | Protheus já em uso, com cadastros e parametrização degradados |
| Primeiro passo | Inventário do legado e extração | **Diagnóstico da base** com `validar_carga.sql`, `simular_obrigacoes.sql` e `o2c_servicos.sql` |
| Natureza do trabalho | Carga completa por ondas | **Saneamento**: corrigir, completar, desativar duplicados, reparametrizar |
| Duplicados | Tratar antes de carregar | **Bloquear** (`_MSBLQL = 1`) e redirecionar, **nunca excluir** cadastro com movimento |
| Risco principal | Atraso por dados sujos do legado | Mexer em dado com histórico fiscal e contábil |
| Carga | Inclusão (MILE MVC/ExecAuto) | Alteração em lote (MILE MVC com alteração pela chave), com aprovação do dono |

## 3. Ondas de carga (ordem por dependência)

A ordem importa: cada onda usa as anteriores (o cliente precisa da natureza e da conta; o título precisa do cliente).

| Onda | Objeto | Tabela | Rotina / caminho de carga | Depende de |
|---|---|---|---|---|
| **0 Estrutura** | Empresas e filiais | SYS_COMPANY | `FWCONFIGFI` (gestão de empresas) | — |
| | Parâmetros (`MV_*`) | SX6 | Configurador, com backup e registro | — |
| | Moedas, calendário contábil | — / CTG | `CTBA010` | — |
| | Municípios IBGE | CC2 | Atualização TOTVS (conferir se está completa) | — |
| **1 Configuração** | Plano de contas | CT1 | `CTBA020` (MILE) | — |
| | Plano referencial (ECD) | CVD/CVN | SIGACTB | CT1 |
| | Centros de custo, item, classe | CTT, CTD, CTH | `CTBA030`, `CTBA040`, `CTBA060` | — |
| | Naturezas financeiras | SED | `FINA010` | CT1 |
| | Condições de pagamento | SE4 | `MATA360` | — |
| | Bancos e contas | SA6 | `MATA070` | CT1 |
| | TES | SF4 | `MATA080` (normalmente pela tela, com o fiscal) | CT1 |
| | Configurador de Tributos | F2E, F20–F28, F2B, CJ2 | `FISA170` | TES, produtos |
| | Lançamentos padrão | CT5 | `CTBA080` | CT1 |
| | Grupos de produto, tipos de contrato, índices | SBM, CN1, CN6 | `MATA035`, GCT, `CNTA070` | — |
| | Aprovadores e alçadas | SAK/SAL | `MATA095`, `MATA114` | usuários |
| | Usuários e grupos | — | `CFGA510`, `CFGA520` (matriz SoD) | — |
| **2 Mestres** | Clientes | SA1 | MILE MVC `CRMA980` | SED, CT1, SE4, CC2 |
| | Fornecedores | SA2 | MILE `MATA020` | SED, CT1, SE4, CC2 |
| | Produtos e serviços | SB1 (+ SB5, F2Q) | MILE MVC `MATA010` | CT1, SBM, SF4 |
| | Vendedores, transportadoras | SA3, SA4 | `MATA040`, `MATA050` | — |
| | Produto × fornecedor | SA5 | `MATA061` | SA2, SB1 |
| **3 Saldos e abertos** (data de corte) | Saldos contábeis iniciais | CT2 | Lançamento de abertura (`CTBA102` ou `CTBA500` por TXT) | CT1, CTT |
| | Títulos a receber em aberto | SE1 | MILE ExecAuto `FINA040` | SA1, SED |
| | Títulos a pagar em aberto | SE2 | MILE ExecAuto `FINA050` | SA2, SED |
| | Saldos bancários | SE8/SE5 | `FINA100` (movimento de implantação) | SA6 |
| | Estoque inicial | SB9/SB2 | `MATA220` (saldos iniciais) | SB1 |
| | Ativo fixo (bens + valores + depreciação acumulada) | SN1, SN3 | MILE `ATFA012` | CT1, CTT, SNG |
| | Contratos vigentes (saldo a medir) | CN9, CNA, CNB, CNF | MILE MVC `CNTA300` | SA1, SB1, SE4, CN1 |
| **4 Histórico** (opcional) | Notas fiscais de períodos anteriores | SF1/SF2/SFT | `MATA915` (importação de NF-e por XML) | mestres |

**Regra para o histórico:** só migrar se houver obrigação que dependa dele (ex.: retificação de período ainda aberto). Normalmente o legado fica disponível para consulta.

## 4. Campos: obrigatórios × importantes para as integrações

O `gerar_layout.ps1` marca três níveis em cada campo:
1. **Obrigatório:** `X3_OBRIGAT` marcado ou parte da chave única.
2. **Integração:** usado por NF-e/NFS-e, SPED, EFD-Contribuições, Reinf, ECD, TAF, CNAB ou reforma. A coluna diz qual.
3. **Essencial:** obrigatórios + integrações + campos recomendados + campos de browse. É o que vai no modelo essencial.

**Principais campos de integração para empresa de serviços:**

| Cadastro | Campo | Usado por |
|---|---|---|
| Cliente | `A1_CGC`, `A1_NOME`, `A1_END`, `A1_BAIRRO`, `A1_COMPLEM`, `A1_EST`, `A1_COD_MUN`, `A1_CEP` | NF-e/NFS-e, SPED 0150 |
| | `A1_CODPAIS` | NF-e, SPED 0150 (país Bacen) |
| | `A1_INSCR`, `A1_CONTRIB` | NF-e (indicador da IE do destinatário) |
| | `A1_INSCRM` | NFS-e (tomador) |
| | `A1_EMAIL` | Envio de XML, DANFE, NFS-e e boleto |
| | `A1_RECISS`, `A1_RECINSS`, `A1_RECIRRF`, `A1_RECPIS`, `A1_RECCOFI`, `A1_RECCSLL`, `A1_ABATIMP`, `A1_SIMPNAC` | Retenções, Reinf R-2020 |
| Fornecedor | `A2_CGC`, `A2_COD_MUN`, `A2_CODPAIS`, `A2_INSCR` | SPED 0150, Reinf |
| | `A2_RECINSS`, `A2_CALCIRF`, `A2_RECPIS`, `A2_RECCOFI`, `A2_RECCSLL`, `A2_CPRB` | Retenções, Reinf R-2010/R-4020 |
| | `A2_BANCO`, `A2_AGENCIA`, `A2_NUMCON` | Pagamento por CNAB |
| Serviço | `B1_CODISS` (LC 116), `B1_TRIBMUN`, `B1_ALIQISS` | NFS-e, livros de ISS, SPED 0200 |
| | `B5_NBS` | NFS-e nacional, reforma (CBS/IBS) |
| | `B5_TPESOC` / `F2Q_TPSERV` | Reinf R-2010/R-2020 (tipo de serviço) |
| | `B1_INSS`, `B1_IRRF`, `B1_PIS`, `B1_COFINS`, `B1_CSLL` | Retenções |
| | `B1_GRPNATR` | EFD-Contribuições (natureza da receita) |
| Natureza | `ED_NATREN` | **Reinf R-4010/R-4020** (natureza de rendimento) |
| | `ED_CSTPIS`, `ED_CSTCOF`, `ED_CODRET` | EFD-Contribuições, código de recolhimento |
| TES | `F4_DUPLIC` | Financeiro e TAF (participante só integra com movimento que gera duplicata) |
| | `F4_CSTISS`, `F4_RETISS`, `F4_NATOPNF` | NFS-e |
| | `F4_CSTPIS`, `F4_CSTCOF`, `F4_GRPNATR` | EFD-Contribuições |
| Plano de contas | `CT1_NTSPED`, `CT1_CTASUP`, vínculo no `CVD` | ECD/ECF |

## 5. Padrão dos arquivos de carga

| Item | Padrão | Por quê |
|---|---|---|
| Separador | **`;`** | A vírgula é o separador decimal no Brasil. O `;` **não pode aparecer nos dados** (limite do MILE): higienizar endereços e descrições. Para texto livre pesado, usar `\|` |
| Codificação | **ANSI / Windows-1252, sem BOM** | É a do Protheus. O BOM gruda lixo no primeiro campo; UTF-8 estraga os acentos |
| Fim de linha | CR+LF | Exigência do MILE |
| Tamanho da linha | Até **1.022 caracteres** | Limite do MILE. Usar o modelo essencial; se precisar, dividir em duas cargas |
| Cabeçalho | 1ª linha com os nomes dos campos; processar a partir da linha 2 | Arquivo autoexplicativo e conferível |
| Datas | `AAAAMMDD` | Sem ambiguidade dia/mês; converter na expressão do layout |
| Números | Vírgula decimal, sem milhar | Padrão do layout |
| Documentos | CNPJ, CPF e CEP só com dígitos | Validação e busca |
| Códigos | Como **texto** | O Excel come os zeros à esquerda |
| Nome do arquivo | `<onda>_<tabela>_<assunto>_<AAAAMMDD>_v<nn>.csv` | Ex.: `O2_SA1_clientes_20261201_v03.csv` |
| Granularidade | Um arquivo por objeto; cabeçalho e itens só com canais do MILE | Reprocessamento e log por objeto |

**Layouts no MILE (`CFGA600`):**
- um por objeto, com a mesma ordem de colunas do modelo;
- adapter **MVC** sempre que existir, porque inclui e altera; o ExecAuto só inclui;
- exportar o layout em XML para levar de homologação a produção;
- log no `CFGA650` e na tabela `XXE` (campo `XXE_COMPLE` com a pilha completa do erro).

## 6. Fluxo de cada objeto

```
 Extração (legado) → Higienização/transformação → Validação pré-carga (planilha) → Carga (MILE)
      → validar_carga.sql → simular_obrigacoes.sql → Conciliação (contagem/soma) → Aceite do dono
```

**Regras de higienização:**
- **CNPJ/CPF:** só dígitos, com dígito verificador válido; sem duplicados (decidir qual fica e bloquear os outros).
- **Endereço:** UF, município pelo **código IBGE** (não pelo nome), CEP com 8 dígitos; remover `;`.
- **Textos:** sem quebra de linha; tamanho dentro do campo (a ficha mostra o tamanho); maiúsculas conforme o padrão do cliente.
- **Domínios:** campos com opções (combo) só com os valores da coluna `opcoes` da ficha.
- **Referências:** conta contábil, natureza, condição de pagamento, centro de custo e TES precisam existir na onda anterior.

## 7. Ensaios de carga e virada

| Ensaio | Objetivo | Critério de saída |
|---|---|---|
| **E1 – Estrutura** | Todas as ondas com amostra (10–20% ou alguns registros por cenário) | Layouts funcionando; erros de layout e de regra mapeados |
| **E2 – Volume total** | Todas as ondas com 100% dos dados | `validar_carga.sql` limpo; conciliação batendo; **tempo de cada carga medido** |
| **E3 – Ensaio geral** | Repetir a virada inteira no cronograma real (com data de corte simulada) | Virada cabe na janela; `simular_obrigacoes.sql` sem pendência crítica; aceite dos donos |

**Lição do ambiente local:** no teste do MILE com produtos, a inclusão falhou por causa de uma função ausente no inicializador de campos padrão (`INCCPY`). Só o ensaio revela esse tipo de erro: ele não aparece no papel.

**Cronograma da virada (exemplo):**
| Quando | Atividade |
|---|---|
| D-10 | Congelar cadastros no legado (só inclusões urgentes, registradas) |
| D-5 | Carga das ondas 0–2 em produção + validação |
| D-1 | Fechamento do legado na data de corte; extração dos saldos e abertos |
| D0 | Carga da onda 3 + conciliação + **go/no-go** do comitê |
| D+1 | Liberação dos usuários; operação assistida |

## 8. Conciliação (prova de que a carga está certa)

| Objeto | Conferência | Fonte de comparação |
|---|---|---|
| Cadastros | Contagem por tipo (V15) | Total de registros extraídos |
| Plano de contas | Contagem; hierarquia (V09); referencial (S08) | Plano do legado |
| Saldos contábeis | Balancete de abertura = balancete final do legado | Legado |
| Receber / pagar | Quantidade e saldo por tipo (V12) = razão de clientes e fornecedores | Posição do legado e razão |
| Ativo | Itens, valor original e depreciação acumulada por conta (V13) | Razão do imobilizado e relatório do legado |
| Estoque | Quantidade e valor por armazém | Inventário na data de corte |
| Contratos | Valor contratado e saldo a medir | Planilha de contratos vigentes |

Cada linha recebe a assinatura do dono do dado no termo de aceite.

## 9. Revitalização: roteiro

1. **Diagnóstico** (só leitura): `validar_carga.sql`, `simular_obrigacoes.sql`, `o2c_servicos.sql`. O resultado vira um relatório de achados por tipo, prioridade e dono.
2. **Plano de saneamento** por prioridade:
   - (a) impede obrigação fiscal;
   - (b) gera erro de cálculo ou de cobrança;
   - (c) qualidade cadastral.
3. **Fichas de layout** (`gerar_layout.ps1`) só com os campos a corrigir. Carga de **alteração** pelo MILE MVC (chave única).
4. **Duplicados:** escolher o cadastro "sobrevivente", bloquear os demais (`_MSBLQL = 1`) e orientar o uso. Excluir só cadastro sem nenhum movimento.
5. **Reparametrização** (TES, naturezas, Configurador de Tributos) com teste em homologação antes de produção.
6. **Repetir o diagnóstico** e mostrar a evolução, o "antes e depois", como indicador do projeto.

## 10. Papéis (RACI resumido)

| Atividade | Consultoria | Key user (dono do dado) | TI do cliente | Fiscal/contábil |
|---|---|---|---|---|
| Fichas e modelos de layout | R | C | I | C |
| Extração do legado | C | C | R | I |
| Higienização | C | **R** | C | C |
| Carga (MILE) e validação técnica | **R** | I | C | I |
| Conciliação e aceite | C | **R/A** | I | R (saldos) |
| Prontidão fiscal (simulação) | R | I | I | **A** |

## 11. Riscos

| Risco | Mitigação |
|---|---|
| Legado com cadastros duplicados e incompletos | Higienização como entregável; `validar_carga.sql` desde o E1 |
| Campos de integração esquecidos (só os obrigatórios carregados) | Modelo essencial com a coluna `integracoes`; `simular_obrigacoes.sql` no E2 |
| Carga não cabe na janela da virada | Tempo medido no E2; paralelizar objetos independentes; carregar mestres antes do D0 |
| Erro de regra só descoberto na virada | Três ensaios; nada entra no E3 sem ter passado no E2 |
| Dado sensível exposto | Arquivos só no ambiente do cliente; nada no repositório |
