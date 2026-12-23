# Método de implantação e revitalização Protheus

Versão 1.0 · 02/12/2026 · **gerado a partir de metodo/catalogo.json: não editar à mão** (edite o catálogo e rode metodo\gerar_portal.ps1).

Portal interativo: abrir `metodo/portal.html` no navegador (busca, etapas, variáveis e cópia de comandos e prompts).

## Regras gerais
- Somente o ambiente local para estudo; nunca o projeto dashboard_totvs (Live).
- Dados reais e resultados de consultas de clientes não vão para estudos nem para o git.
- Ferramentas são somente leitura; alterar dados, compilar, aplicar patch ou reiniciar só com confirmação.
- Senhas nunca em prompt, chat, perfil ou git (cloud: conectar_cloud.ps1 -Acao Credencial, digitada pelo próprio usuário).
- Rotinas e campos citados sempre conferidos nos menus (.xnu) e no dicionário (SX3 com o sufixo da empresa).

## Temas
- 🧭 [Implantação do Backoffice (serviços)](#implantacao): Metodologia geral do projeto: fases, governança, módulos, integrações, controles e fechamento.
- 💰 [O2C de serviços (contrato → caixa)](#o2c): Contrato, medição, pedido, NFS-e, título, cobrança, recebimento e contabilização.
- 📦 [Importação de dados (carga e saneamento)](#dados): Ondas por dependência, layouts do dicionário, higienização, ensaios E1–E3, conciliação.
- 🧾 [Obrigações fiscais](#obrigacoes): NFS-e, ISS, EFD-Contribuições, Reinf, DCTFWeb, ECD, ECF e reforma: simulação em 3 níveis.
- ⚖️ [Configurador de Tributos e reforma](#tributos): Regras por perfis, fórmulas de base e alíquota, CBS/IBS, RAD, vigências 2026–2033.
- 📡 [TAF (TOTVS Automação Fiscal)](#taf): Espelho fiscal do ERP: integração TSI/Smart Schedule, eventos, transmissão, períodos do Reinf.
- 🚢 [EIC (importação)](#eic): SI, PO, LI, embarque, invoice, DI/DUIMP, despesas, câmbio, NF e custo.
- 🏗️ [Ativo Fixo](#atf): Cadastro (SN1/SN3), depreciação, baixas, conciliação; pendência das contas 1208… no local.
- 🛠️ [Desenvolvimento ADVPL / TLPP](#dev): Do requisito ao commit: dicionário, skills TOTVS, CP1252, revisão, compilação com confirmação, teste.
- ☁️ [Ambientes cloud de clientes](#cloud): Ficha de dados, perfil sem senha, credencial DPAPI, teste de acesso, prompt-padrão.
- 📚 [Ambiente local e fontes de estudo](#referencias): Virada 2510, MILE, GitHub, blogs e regras de uso das fontes externas.

<a id="implantacao"></a>
## 🧭 Implantação do Backoffice (serviços)

Metodologia geral do projeto: fases, governança, módulos, integrações, controles e fechamento.

**Estudos:** [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md)

**Skills:** `implantacao-o2c-servicos`, `implantacao-dados`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Iniciação** | Abrir o projeto: patrocinador, comitê, key users, cronograma macro. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#2-metodologia-de-implantação) |  | Termo de abertura<br>Comitês e key users nomeados<br>Cronograma macro (6–8 meses de referência) |
| 2 | **Diagnóstico (As-Is)** | Mapear processos atuais, volumes, legado e obrigações. Em revitalização, diagnosticar a base Protheus. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#3-mapa-de-integrações)<br>[plano-importacao-dados.md](../estudos/plano-importacao-dados.md#2-implantação--revitalização) | Diagnóstico O2C (revitalização)<br>Qualidade dos cadastros<br>Prontidão das obrigações<br>Auditoria do Configurador de Tributos | Processos As-Is validados<br>Relatório de achados por tipo, prioridade e dono (sem dados no git) |
| 3 | **Desenho (To-Be / Blueprint)** | Processos futuros no padrão, fit-gap, parametrização-alvo, plano de contas, SoD, matriz de controles. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#4-módulos-processo-prática-de-mercado-e-controles)<br>[implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#6-matriz-de-controles-e-segregação-de-funções) |  | Blueprint assinado<br>Fit-gap com decisão por gap (processo, parâmetro, PE, fonte)<br>Matriz SoD e matriz de controles |
| 4 | **Construção** | Parametrizar, cadastrar, configurar LPs, TES, Configurador de Tributos, integrações; customizações aprovadas. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#8-customizações-critérios)<br>[configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md) |  | Ambiente de homologação completo<br>Inventário de customizações |
| 5 | **Testes** | Unitário, integrado ponta a ponta, UAT e fechamento-teste. | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#7-roteiro-de-testes-integrados)<br>[obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md#5-roteiro-de-testes-de-obrigações-homologação) |  | Roteiros executados com evidência<br>Fechamento-teste batendo |
| 6 | **Treinamento** | Key users multiplicadores, manuais por processo, usuários finais por perfil. |  |  | Manuais por processo<br>Lista de presença / aptos por perfil |
| 7 | **Virada (cutover)** | Carga de saldos e abertos, congelamento do legado, conciliação, go/no-go. | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#7-ensaios-de-carga-e-virada)<br>[obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md#7-checklist-de-prontidão-para-a-virada) |  | Saldos conciliados legado × Protheus<br>Go/no-go do comitê |
| 8 | **Operação assistida** | Suporte intensivo e primeiro fechamento mensal acompanhado. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#5-fechamento-mensal-integrado-ordem-e-responsáveis) |  | Primeiro fechamento no prazo<br>Entrega sombra das obrigações (meses 1 e 2) |
| 9 | **Encerramento** | Lições aprendidas, passagem à sustentação, backlog. |  |  | Aceite formal<br>Lições aprendidas |

<a id="o2c"></a>
## 💰 O2C de serviços (contrato → caixa)

Contrato, medição, pedido, NFS-e, título, cobrança, recebimento e contabilização.

**Estudos:** [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md) · [faturamento-protheus12-tdn.md](../estudos/faturamento-protheus12-tdn.md) · [fiscal-protheus12-tdn.md](../estudos/fiscal-protheus12-tdn.md)

**Skills:** `implantacao-o2c-servicos`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Levantamento** | Aplicar o questionário L01–L15 e definir o modelo de faturamento. | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#3-questionário-de-levantamento-pergunta--impacto-na-configuração)<br>[o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#2-modelos-de-faturamento-de-serviços-qual-usar) |  | Questionário respondido<br>Modelo de faturamento por tipo de contrato |
| 2 | **Parametrização** | Cliente, serviço, TES, contratos, NFS-e/TSS, financeiro, LPs. | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#4-checklist-de-parametrização)<br>[faturamento-protheus12-tdn.md](../estudos/faturamento-protheus12-tdn.md) |  | Checklist 4.1–4.5 concluído |
| 3 | **Testes** | T01–T12 conferindo contrato, nota, título e contabilidade. | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#7-roteiro-de-testes-integrados) |  | Evidências T01–T12 |
| 4 | **Controles e KPIs** | Controles O01–O15 e indicadores (DSO, inadimplência, receita não faturada). | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#5-controles-do-o2c)<br>[o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#6-indicadores-kpis-do-o2c) | Diagnóstico Q01–Q14 | Rotina mensal de controles com dono |
| 5 | **Diagnóstico (revitalização)** | Rodar Q01–Q14 numa base existente e apresentar os achados. | [o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#9-como-apresentar-o-diagnóstico-ao-cliente)<br>[o2c-servicos-blueprint.md](../estudos/o2c-servicos-blueprint.md#8-armadilhas-conhecidas-do-o2c) | Diagnóstico Q01–Q14 | Tabela achado → consulta → leitura → ação |

<a id="dados"></a>
## 📦 Importação de dados (carga e saneamento)

Ondas por dependência, layouts do dicionário, higienização, ensaios E1–E3, conciliação.

**Estudos:** [plano-importacao-dados.md](../estudos/plano-importacao-dados.md) · [mile-importador.md](../estudos/mile-importador.md)

**Skills:** `implantacao-dados`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Inventário e ondas** | Listar objetos e ordenar em ondas (estrutura, configuração, mestres, saldos, histórico). | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#3-ondas-de-carga-ordem-por-dependência) |  | Lista de objetos por onda com dono |
| 2 | **Layouts** | Gerar fichas e modelos a partir do dicionário da base (obrigatórios + integrações). | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#4-campos-obrigatórios--importantes-para-as-integrações)<br>[plano-importacao-dados.md](../estudos/plano-importacao-dados.md#5-padrão-dos-arquivos-de-carga) | Gerar layouts | Fichas (_dicionario.csv) e modelos essenciais por tabela |
| 3 | **Higienização** | CNPJ/CPF, IBGE, textos sem ';', domínios, referências existentes. | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#6-fluxo-de-cada-objeto) |  | Arquivos no padrão: ';', ANSI sem BOM, CR+LF, ≤1022 caracteres |
| 4 | **Ensaios de carga (E1–E3)** | Carregar pelo MILE (MVC de preferência), medir tempos, corrigir erros de regra. | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#7-ensaios-de-carga-e-virada)<br>[mile-importador.md](../estudos/mile-importador.md) |  | Layouts MILE exportados (XML)<br>Tempos por objeto |
| 5 | **Validação e conciliação** | V01–V15 + S01–S10 + contagens e somas contra a origem. | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#8-conciliação-prova-de-que-a-carga-está-certa) | Validação pós-carga<br>Prontidão das obrigações | Termo de aceite por objeto assinado pelo dono |
| 6 | **Revitalização** | Diagnóstico, plano de saneamento, cargas de alteração, bloqueio de duplicados. | [plano-importacao-dados.md](../estudos/plano-importacao-dados.md#9-revitalização-roteiro) |  | Antes e depois do diagnóstico |

<a id="obrigacoes"></a>
## 🧾 Obrigações fiscais

NFS-e, ISS, EFD-Contribuições, Reinf, DCTFWeb, ECD, ECF e reforma: simulação em 3 níveis.

**Estudos:** [obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md) · [taf-como-funciona.md](../estudos/taf-como-funciona.md) · [fiscal-protheus12-tdn.md](../estudos/fiscal-protheus12-tdn.md)

**Skills:** `implantacao-dados`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Mapeamento** | Quais obrigações o cliente entrega, onde se geram e de onde vêm os dados. | [obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md#2-mapa-das-obrigações-de-uma-empresa-de-serviços)<br>[fiscal-protheus12-tdn.md](../estudos/fiscal-protheus12-tdn.md) |  | Mapa de obrigações com responsável (conferir prazos no calendário oficial) |
| 2 | **Prontidão (nível 1)** | Campos exigidos preenchidos antes da primeira entrega. | [obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md#4-simulação-em-três-níveis) | Simulação S01–S10 | Pendências por obrigação com dono |
| 3 | **Geração e validação (nível 2)** | Gerar arquivo real com um mês de homologação e passar no PVA/validador. |  |  | Arquivos validados (EFD-Contribuições, ECD, SPED) |
| 4 | **Transmissão em teste (nível 3)** | Ambiente de testes do governo (Reinf/eSocial produção restrita). | [taf-como-funciona.md](../estudos/taf-como-funciona.md#5-períodos-do-reinf) |  | Recibos/totalizadores de teste |
| 5 | **Entrega sombra e rotina** | Meses 1 e 2 gerados antes do prazo; rotina mensal com controles G01–G08. | [obrigacoes-fiscais-implantacao.md](../estudos/obrigacoes-fiscais-implantacao.md#6-controles-e-governança) |  | Calendário com responsáveis<br>Conciliação tripla mensal |

<a id="tributos"></a>
## ⚖️ Configurador de Tributos e reforma

Regras por perfis, fórmulas de base e alíquota, CBS/IBS, RAD, vigências 2026–2033.

**Estudos:** [configurador-tributos-reforma.md](../estudos/configurador-tributos-reforma.md) · [configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md) · [fiscal-protheus12-tdn.md](../estudos/fiscal-protheus12-tdn.md)

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Tributos e perfis** | Cadastrar tributos (F2E) e perfis de produto, operação, participante e UF. | [reforma-jornada-riscos-armadilhas.md](../estudos/reforma-jornada-riscos-armadilhas.md)<br>[configurador-tributos-reforma.md](../estudos/configurador-tributos-reforma.md#2-como-ele-é-montado-a-árvore-de-uma-regra) |  | Perfis genéricos + exceções nomeados |
| 2 | **Fórmulas de base e alíquota** | Montar bases (F27) e alíquotas (F28) com os códigos recomendados e os prefixos O:, I:, B:, A:, VAL:. | [configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md#2-a-gramática-das-fórmulas)<br>[configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md#6-receitas-de-fórmula-empresa-de-serviços) |  | Memória de cálculo por cenário (fiscal) |
| 3 | **Regra de cálculo e escrituração** | Amarrar base, alíquota, perfis, vigência, escrituração e regra financeira (RAD). | [configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md#5-regra-de-cálculo--documento-fiscal-f2b-recursos-avançados)<br>[configurador-tributos-reforma.md](../estudos/configurador-tributos-reforma.md#4-configuração-do-cbsibs-o-caminho-oficial)<br>[tributos-rad-ibs-cbs.md](../estudos/manuais/tributos-rad-ibs-cbs.md) |  | Regras em status 'Em teste' |
| 4 | **Testes e aprovação** | Simular no pedido, conferir no FISSV022, aprovar. | [configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md#8-como-validar-uma-fórmula-memória-de-cálculo)<br>[configurador-tributos-reforma.md](../estudos/configurador-tributos-reforma.md#63-matriz-mínima-de-cenários-de-teste-empresa-de-serviços) |  | Regras 'Aprovadas' com evidência |
| 5 | **Auditoria** | C01–C08: códigos a descontinuar, sem escrituração, em teste, vigência sobreposta. | [configurador-tributos-formulas.md](../estudos/configurador-tributos-formulas.md#9-auditoria-da-configuração-auditar_configuradorsql) | Auditoria do Configurador | Relatório de auditoria (sem dados no git) |
| 6 | **Virada 2027** | Nova vigência de CBS/IBS, fim de PIS/COFINS, CJ2_STOTNF = 6. | [configurador-tributos-reforma.md](../estudos/configurador-tributos-reforma.md#3-a-reforma-tributária-em-uma-página)<br>[fiscal-protheus12-tdn.md](../estudos/fiscal-protheus12-tdn.md) |  | Regras com vigência 01/01/2027 testadas |

<a id="taf"></a>
## 📡 TAF (TOTVS Automação Fiscal)

Espelho fiscal do ERP: integração TSI/Smart Schedule, eventos, transmissão, períodos do Reinf.

**Estudos:** [taf-como-funciona.md](../estudos/taf-como-funciona.md)

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Configuração** | Wizard do TAF, TSS (MV_SPEDURL), ambiente de transmissão 2 em teste. | [taf-como-funciona.md](../estudos/taf-como-funciona.md#8-situação-no-ambiente-local) |  | TAF e TSS configurados |
| 2 | **Integração ERP → TAF** | TSI (S_T_A_M_P_) ou Smart Schedule (sem volta); tratar a V5R e os documentos divergentes. | [taf-como-funciona.md](../estudos/taf-como-funciona.md#2-como-os-dados-entram-integração-erp--taf) |  | Integração sem erros na V5R |
| 3 | **Eventos e transmissão** | Ciclo de vida: status, versão, recibo atual e anterior, retificação. | [taf-como-funciona.md](../estudos/taf-como-funciona.md#4-ciclo-de-vida-de-um-evento-exemplo-reinf-r-2010)<br>[taf-monitor-eventos-reforma.md](../estudos/manuais/taf-monitor-eventos-reforma.md) |  | Eventos com status 4<br>Eventos da reforma (TAFA635) enviados em homologação: R10a–R10f |
| 4 | **Períodos e fechamento** | R-2099/R-4099 só após conferência; R-2098 para reabrir. | [taf-como-funciona.md](../estudos/taf-como-funciona.md#5-períodos-do-reinf)<br>[taf-como-funciona.md](../estudos/taf-como-funciona.md#6-efd-reinf-para-empresa-de-serviços) |  | Totalizadores = apuração do Financeiro |

<a id="eic"></a>
## 🚢 EIC (importação)

SI, PO, LI, embarque, invoice, DI/DUIMP, despesas, câmbio, NF e custo.

**Estudos:** [eic-importacao.md](../estudos/eic-importacao.md)

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Cadastros** | Importadores, despachantes, portos, incoterms, moedas, NCM, despesas. | [eic-importacao.md](../estudos/eic-importacao.md#3-cadastros-básicos-antes-da-primeira-importação) |  |  |
| 2 | **Fluxo da importação** | Da SI à NF de entrada, com rotinas e tabelas. | [eic-importacao.md](../estudos/eic-importacao.md#2-o-fluxo-com-rotinas-e-tabelas) |  |  |
| 3 | **DUIMP / Portal Único** | Catálogo de produtos, operador estrangeiro, LPCO, integração. | [eic-importacao.md](../estudos/eic-importacao.md#4-duimp-e-portal-único-mudança-importante) |  |  |
| 4 | **Simulação** | Roteiro de importação ponta a ponta no ambiente local (com autorização). | [eic-importacao.md](../estudos/eic-importacao.md#8-roteiro-para-simular-uma-importação-no-ambiente-local) |  |  |

<a id="atf"></a>
## 🏗️ Ativo Fixo

Cadastro (SN1/SN3), depreciação, baixas, conciliação; pendência das contas 1208… no local.

**Estudos:** [ativo-fixo-protheus-local.md](../estudos/ativo-fixo-protheus-local.md)

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Pendência das contas** | Resolver as contas de 10 dígitos dos bens fora do plano local antes de contabilizar. | [ativo-fixo-protheus-local.md](../estudos/ativo-fixo-protheus-local.md) | Contas inexistentes (V08) |  |
| 2 | **Depreciação e fechamento** | Cálculo mensal (ATFA050), aprovação de baixa (ATFA126), conciliação SN3 × contábil. | [implantacao-backoffice-servicos.md](../estudos/implantacao-backoffice-servicos.md#48-ativo-fixo-sigaatf) |  |  |

<a id="dev"></a>
## 🛠️ Desenvolvimento ADVPL / TLPP

Do requisito ao commit: dicionário, skills TOTVS, CP1252, revisão, compilação com confirmação, teste.

**Estudos:** [SKILL.md](../.claude/skills/protheus-dev-local/SKILL.md) · [github-protheus.md](../estudos/github-protheus.md) · [blacktdn-protheus.md](../estudos/blacktdn-protheus.md) · [protheusadvpl-site.md](../estudos/protheusadvpl-site.md)

**Skills:** `protheus-dev-local`, `data-dictionary-lookup`, `query-builder`, `mvc-generator`, `entry-point-designer`, `fwmsexcelxlsx-generator`, `tlpp-rest-endpoint-generator`, `code-review`, `utf8-to-cp1252-conversion`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Requisito e dicionário** | Entender o pedido e consultar o dicionário (sufixo 990 no local). |  |  |  |
| 2 | **Código** | Escolher a skill TOTVS certa; fonte em fontes/<MODULO>; nome ≤ 8 caracteres. |  |  |  |
| 3 | **Revisão e encoding** | utf8-to-cp1252-conversion + code-review. |  |  |  |
| 4 | **Compilar e testar** | Só com confirmação; reconectar o TDS após patch; testar no 8099 e no error.log. | [blacktdn-protheus.md](../estudos/blacktdn-protheus.md#1-compilou-mas-o-rpo-não-mudou-ago2026) |  |  |
| 5 | **Registrar** | Estudo em estudos/ e commit no GitHub. |  |  |  |

<a id="cloud"></a>
## ☁️ Ambientes cloud de clientes

Ficha de dados, perfil sem senha, credencial DPAPI, teste de acesso, prompt-padrão.

**Estudos:** [conexao-ambientes-cloud.md](../estudos/conexao-ambientes-cloud.md)

**Skills:** `ambiente-cloud`

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Ficha de dados** | Pedir ao cliente/provedor os 16 dados do ambiente (sem senha). | [conexao-ambientes-cloud.md](../estudos/conexao-ambientes-cloud.md#2-ficha-de-dados-o-que-pedir-para-cada-ambiente) |  |  |
| 2 | **Perfil e credencial** | Criar C:\TOTVS\cloud\perfis\<perfil>.json e gravar a senha (o próprio usuário). |  | Gravar credencial (você digita) |  |
| 3 | **Teste de acesso** | DNS, portas, SmartClient HTML, REST e banco só leitura. |  | Testar<br>Listar perfis |  |
| 4 | **Trabalho na sessão** | Colar o prompt-padrão com cliente, perfil, tipo e objetivo. | [conexao-ambientes-cloud.md](../estudos/conexao-ambientes-cloud.md#4-prompt-padrão-para-iniciar-o-trabalho-num-ambiente-cloud) |  |  |
| 5 | **Produção** | Checklist: aprovação, janela, backup, teste prévio em homologação. | [conexao-ambientes-cloud.md](../estudos/conexao-ambientes-cloud.md#6-checklist-antes-de-trabalhar-em-produção) |  |  |

<a id="referencias"></a>
## 📚 Ambiente local e fontes de estudo

Virada 2510, MILE, GitHub, blogs e regras de uso das fontes externas.

**Estudos:** [procedimentos-20261128.md](../estudos/procedimentos-20261128.md) · [github-protheus.md](../estudos/github-protheus.md) · [blacktdn-protheus.md](../estudos/blacktdn-protheus.md) · [blacktdn-indice.md](../estudos/blacktdn-indice.md) · [protheusadvpl-site.md](../estudos/protheusadvpl-site.md) · [mile-importador.md](../estudos/mile-importador.md)

| # | Etapa | Objetivo | Ler | Executar | Entregáveis |
|---|---|---|---|---|---|
| 1 | **Ambiente local** | Portas, logs, virada 2510, senha do admin, layouts locais. | [CLAUDE.md](../CLAUDE.md)<br>[procedimentos-20261128.md](../estudos/procedimentos-20261128.md) |  |  |
| 2 | **Fontes externas** | Conferir robots.txt antes de estudar um site; resumir com nossas palavras; nunca copiar. | [github-protheus.md](../estudos/github-protheus.md)<br>[blacktdn-protheus.md](../estudos/blacktdn-protheus.md)<br>[protheusadvpl-site.md](../estudos/protheusadvpl-site.md) |  |  |
