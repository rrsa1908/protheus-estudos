# Protheus local do Robson (C:\TOTVS)

Responda sempre em português e chame o usuário de Robson.

## Regras
- Este é o ambiente **local de testes**. Ele **não** tem relação com a produção da empresa (a "Live", no projeto `C:\Users\rrsa\code\dashboard_totvs`). Não acesse aquele projeto, os scripts dele nem as conexões de banco dele.
- Não altere `.ini`, RPO, dicionário (SX) nem dados sem pedido explícito do Robson. Antes de editar um `.ini`, faça backup (`arquivo.bak_AAAAMMDD_motivo`).
- Compilar no RPO, aplicar patch ou reiniciar o AppServer: só depois de confirmar com o Robson.
- Consultas ao banco são **somente leitura**, salvo pedido explícito.
- **Abrir qualquer ambiente Protheus (webapp, local ou cloud): programa inicial sempre `SIGAMDI`.** Nunca digitar `FISA170` nem outra rotina na tela de Parâmetros Iniciais (dá o erro "must be declared as main or user"). Depois de logado, abrir a rotina pelo menu ou pela busca. Confira o ambiente no servidor (ex.: `CD2TEZ_DEV`, `CD2TEZ_HOM`; sem `_BOA`). A senha o Robson digita.

## Duas máquinas
- O Robson trabalha em dois notebooks na mesma rede, com os clientes divididos entre eles. Guia: `C:\TOTVS\estudos\notebook2-instalacao.md`.
- **Regras gerais (todas as máquinas e clientes): `C:\TOTVS\estudos\regras-de-trabalho.md`. Ler no início do trabalho.**
- Se não existir `C:\TOTVS\Erp`, esta máquina é o **notebook 2**: não há Protheus local (não rodar `sqlcmd` nem procurar o AppServer); o trabalho é só nos ambientes cloud dos clientes desta máquina. A seção "Ambiente" abaixo vale só para o notebook 1.

## Ambiente
- AppServer: `C:\TOTVS\Erp\Protheus\appserver\appserver.exe`, executado pelo serviço `.TOTVS_PROTHEUS` (parar/iniciar exige administrador; `-console` só em manutenção). Versão 24.3.1.11, build 7.00.240223P-20261125. Release 12.1.2510.
- appserver.ini: um ambiente, `ENVIRONMENT`. RootPath `C:\TOTVS\ERP\Protheus_Data`, StartPath `\system\`, SourcePath `C:\TOTVS\ERP\Protheus\apo\2510`, RPO custom `apo\mycustom.rpo`. Cópias: `appserver.ini.normal_exp2611` (normal) e `appserver.ini.excl_exp2611` (exclusivo: sem REST/jobs, para patch).
- Portas: TCP/TDS **1257** (multiprotocolo) · SmartClient HTML na própria **1257** (https://localhost:1257/webapp/; desde o WebApp 10.2.5 a 8099 só mostra um aviso de mudança de porta) · REST **8080** (`/rest`) · WebAgent 21021 · DBAccess **7890** · License Server Virtual 5555.
- Banco: MSSQL local, database `TOTVS`, tabelas com sufixo `990` (Grupo **99 – TESTE**, Filial **01 – MATRIZ**). Para ler: `sqlcmd -S localhost -E -d TOTVS -W -Q "..."` (filtrar `D_E_L_E_T_=' '`).
- Dicionário de dados: fica no banco **com o sufixo 990** (`SX2990`, `SX3990`, `SIX990`, `SX6990`...). As tabelas sem sufixo (`SX3` etc.) existem mas estão praticamente vazias (a `SX3` tem 7 registros). Use o sufixo 990 mesmo quando a skill `data-dictionary-lookup` mandar usar a tabela sem sufixo. Nos nomes de coluna, maiúsculas e minúsculas não fazem diferença no MSSQL.
- Ativo Fixo: a SN1 (`SN1990`, 407 bens) é o cadastro; as contas contábeis e os valores de depreciação ficam na SN3.
- Logs: `Protheus_Data\system\error.log` (erros de thread/REST), `appserver\webapp.log`, `DBaccess\dbconsole.log`. O `appserver\console.log` não é atualizado no modo `-console`.
- Central de Diagnóstico: **Shift+F6** dentro de um módulo; menu ⋮ = Atualizar / Enviar dados / Sincronizar artefatos.

## Desenvolvimento ADVPL / TLPP
- VS Code com TOTVS Developer Studio (`totvs.tds-vscode`); servidor **LOCAL** = 127.0.0.1:1257, secure=1, ambiente `ENVIRONMENT`, usuário `ADMIN` (`~/.totvsls/servers.json`).
- Includes: `C:\TOTVS\Erp\Protheus\include` (há outra cópia em `C:\TOTVS\Protheus\Protheus\include`).
- Fontes de projetos: `C:\TOTVS\.vscode\` (Oficial por módulo, ATUAL2410, Fontes 12.1.2210, OTG, UPCSV…).
- Skill própria **`protheus-dev-local`** (`.claude/skills/protheus-dev-local/`): fluxo de desenvolvimento deste ambiente, do requisito ao teste e ao commit; orquestra as skills da TOTVS. Fontes de estudo ficam em `C:\TOTVS\fontes\<MODULO>\`.
- O site Terminal de Informação bloqueia o Claude no `robots.txt`: não acessar nem copiar o conteúdo dele (só indicar o link ao Robson).
- Skills oficiais da TOTVS (`totvs/engpro-advpl-tlpp-skills`, MIT) instaladas em `C:\TOTVS\.claude\skills\` (origem e commit em `ORIGEM.md`): data-dictionary-lookup, query-builder, code-review, documentation-writer, utf8-to-cp1252-conversion, mvc-generator, entry-point-designer, fwmsexcelxlsx-generator, tlpp-rest-endpoint-generator, advpl-to-tlpp-migration, refactor. As regras deste arquivo (SQL só leitura, compilar só com confirmação) continuam valendo quando uma skill sugerir outra coisa.
- CLI de compilação: `~/.vscode/extensions/totvs.tds-vscode-2.1.6/node_modules/@totvs/tds-ls/bin/windows/advpls.exe` (autenticação em `C:\TOTVS\tools\tds\auth.ini`).

## Método por tema e etapa (comece por aqui)
- Fonte única `C:\TOTVS\metodo\catalogo.json` (11 temas, 53 etapas: objetivo, ler, executar, skills, entregáveis, prompt). `metodo\gerar_portal.ps1` gera `portal.html` (interativo: busca, etapas, variáveis, copiar comandos e prompts) e `MAPA.md`, e valida as referências. Skill `metodo`.
- Ver o portal: configuração `portal-metodo` do `.claude\launch.json` → `http://127.0.0.1:8765/metodo/portal.html` (ou abrir o arquivo no navegador).

## Estudos
- Ativo Fixo: `C:\TOTVS\estudos\ativo-fixo-protheus-local.md`. Os bens usam contas de 10 dígitos (1208…) que não existem no plano local; isso precisa ser resolvido antes de contabilizar.
- **Importação de dados** (implantação e revitalização): `C:\TOTVS\estudos\plano-importacao-dados.md`. Ferramentas em `C:\TOTVS\tools\migracao\` (só leitura): `gerar_layout.ps1` (ficha + modelos a partir do SX3 de qualquer base, com a coluna de integrações), `validar_carga.sql` (V01–V15) e `simular_obrigacoes.sql` (S01–S10). Skill `implantacao-dados`. Arquivos de carga: `;`, ANSI sem BOM, CR+LF, ≤1022 caracteres, datas AAAAMMDD.
- **Obrigações fiscais na implantação**: `C:\TOTVS\estudos\obrigacoes-fiscais-implantacao.md`. Mapa para serviços, caminho de cada obrigação, simulação em 3 níveis, testes F01–F10, controles e checklist de virada.
- **Faturamento (SIGAFAT) pelo TDN inteiro** (4.596 páginas lidas em 22/12/2026; 2.550 são rascunho sem conteúdo): `C:\TOTVS\estudos\faturamento-protheus12-tdn.md` (decisões, passo a passo de serviços, ND/ente governamental, cuidados, testes FT01–FT08) + catálogos em `estudos\faturamento-tdn\` (516 MV_, 283 rotinas, 603 PEs, 316 FAQs, ExecAuto). NF-e/NFS-e e TES Inteligente não têm conteúdo no TDN do Faturamento. Cópia bruta (fora do git): `notas-tdn\faturamento-20261222\`.
- **Livros Fiscais (SIGAFIS) pelo TDN inteiro** (1.517 páginas lidas em 23/12/2026; 101 em rascunho): `C:\TOTVS\estudos\fiscal-protheus12-tdn.md` (TES e TES Inteligente, ISS por município, apuração MATA954, declarações MATA950, retenções, novidades do Configurador, pacotes e correções para 2027, testes FS01–FS08) + catálogos em `estudos\fiscal-tdn\`. Sem NFS-e nacional, Reinf nem apuração CBS/IBS no TDN. Cópia bruta (fora do git): `notas-tdn\fiscal-20261223\`.
- **Fórmulas do Configurador** (base, alíquota, cálculo): `C:\TOTVS\estudos\configurador-tributos-formulas.md`. Gramática (O: operando, I: índice, B: base, A: alíquota, BAS:/ALQ:/VAL: de outra regra), códigos de origem recomendados (base 01,02,03,08,09,10,11; alíquota 04,05,06), ISS por `I:ALQ_SERVICO`, receitas para serviços, ordem de dependência. Auditoria: `tools\diagnostico\auditar_configurador.sql` (C01–C12). Catálogo oficial de operandos (106, TDN 22/12/2026) e uso de cada um: `C:\TOTVS\estudos\configurador-operandos-catalogo.md` (`F28_REDALI` = % de **redução**, fator 1−x/100; `O:ZERO` grava e escritura o tributo zerado).
- **RAD (Recolhimento pelo Adquirente)**: manual `C:\TOTVS\estudos\manuais\tributos-rad-ibs-cbs.md` (v1.1, TDN lido direto em 21/12/2026). Notas por cliente: `rad-recolhimento-adquirente.md` na pasta de cada cliente (TRACKER, Care Plus, PLUSLINK, Sulclean). O TDN recusa leitura automática: abrir no Chrome.
- **Configurador no TDN (índice P12, 29 temas, lido 22/12/2026)**: `C:\TOTVS\estudos\configurador-tdn-p12-temas.md`. Central de Diagnóstico por filial (regra Aprovada + cClassTrib), aprovação de regra, base CBS/IBS 2027 sem PIS/COFINS, operando `T:` por ID TOTVS, compra governamental = `COMPRA_GOV` + `F28_REDADC`, compartilhamento F20–F26/CIO, TES × Configurador. Leitura incompleta (TDN deu rate limit): pendências na seção 4; ler uma página por vez.
- Configurador de Tributos (FISA170) e reforma tributária: `C:\TOTVS\estudos\configurador-tributos-reforma.md`. Estrutura (F2E tributo, F20–F26 perfis, F27 base, F28 alíquota, F2B regra, CJ2 escrituração, CKB cClassTrib), CBS/IBS passo a passo, RAD, cronograma 2026–2033, boas práticas e controles. Local: `MV_RTC55 = 01/01/2026` (reforma ativa), CBS/IBS ainda não cadastrados.
- TAF (obrigações acessórias): `C:\TOTVS\estudos\taf-como-funciona.md`. Integração ERP→TAF (TSI pelo `S_T_A_M_P_`, Smart Schedule sem volta, Extrator), status e ciclo de vida dos eventos, períodos do Reinf, Reinf para serviços, Monitor de Eventos da reforma. Local: TAF nunca usado; ambientes de transmissão = 2 (testes): nunca mudar para 1.
- **O2C de serviços** (estudo interno para implantações em clientes): `C:\TOTVS\estudos\o2c-servicos-blueprint.md`. Diagnóstico de base em `C:\TOTVS\tools\diagnostico\o2c_servicos.sql` (Q01–Q14, só leitura, `-f 65001 -v SUF= FIL= DATA=`). Skill `implantacao-o2c-servicos`.
- Implantação do Backoffice para empresa de serviços: `C:\TOTVS\estudos\implantacao-backoffice-servicos.md`. Metodologia, mapa de integrações, módulos com prática de mercado e controles, fechamento mensal, SoD, matriz de controles, migração. Rotinas e parâmetros conferidos nos menus e no SX6990.
- EIC (importação, SIGAEIC): `C:\TOTVS\estudos\eic-importacao.md`. Fluxo, rotinas do menu, tabelas, parâmetros e DUIMP. O dicionário está completo, mas o módulo nunca foi usado aqui (só 6 tabelas físicas). `MV_EASY` e `MV_EASYFIN` = S.
- BlackTDN (blog do Naldo DJ): lições em `C:\TOTVS\estudos\blacktdn-protheus.md` e índice em `estudos\blacktdn-indice.md`. Destaque: depois de aplicar patch, reconectar o VS Code (ou reiniciar o AppServer), senão a compilação "dá OK" e não entra.
- ProtheusAdvpl (blog do Adilio Costa): resumo em `C:\TOTVS\estudos\protheusadvpl-site.md`. Pontos de entrada e ExecAuto por rotina; `SEMPERM` no CTBA101 = acesso 191; "Thread Priority" no AppServer = porta ocupada.
- Protheus no GitHub (o que estudar, por prioridade): `C:\TOTVS\estudos\github-protheus.md`. Destaques: skills oficiais `totvs/engpro-advpl-tlpp-skills`, relatórios descontinuados na 2510 em `jeanvga/relatorios-protheus-legado`, automação de patch/UPDDISTR em `tgmti/ProtheusAutoUPD`.

## Ambientes cloud de clientes
- Guia e prompt-padrão: `C:\TOTVS\estudos\conexao-ambientes-cloud.md`. Script `C:\TOTVS\tools\cloud\conectar_cloud.ps1` (Listar, Credencial, Testar, Abrir, TDS, Resumo). Skill `ambiente-cloud`.
- Perfis em `C:\TOTVS\cloud\perfis\<perfil>.json` (fora do git, sem senha); senhas criptografadas pelo Windows (DPAPI) em `%APPDATA%\protheus-cloud\`, gravadas só pelo Robson. Perfil `local-teste` aponta para o ambiente local.

## Repositório git
- `C:\TOTVS` é repositório git, ligado ao GitHub privado `rrsa1908/protheus-estudos` (branch `main`). O `.gitignore` ignora tudo e só libera `estudos/`, `tools/`, `fontes/`, `.github/`, `CLAUDE.md`, `README.md`. O `auth.ini` nunca vai para o git.
- O push é feito pelo Terminal do app (o login do GitHub abre no navegador). O shell do Claude não consegue abrir esse login.

## Atualização 23/12/2026 (estado atual)
- Procedimento: `C:\TOTVS\estudos\procedimentos-20261223.md`. AppServer 24.3.1.11, WebApp 10.2.5, LIB ONCA 20261123 (pacote 09/12), SmartLink 2.7.7, Central de Atualizações 2.9.5, expedição contínua de dez/2026 (28 patches, 19 UPDDISTR). Scripts `*_exp2612.sh` em `tools\virada` e `tools\tds`.

## Virada e atualização 28/11/2026
- Procedimento completo: `C:\TOTVS\estudos\procedimentos-20261128.md`. Log: `C:\TOTVS\tools\virada\virada.log`.
- 12.1.2510: AppServer 24.3.1.9, WebApp 10.2.1, WebAgent 1.1.2, DBAccess 26.1.0.1, License Server Virtual 3.7.2, RPO `apo\2510` (LIB ONCA 16/10/2026 + SmartLink 2.7.6 + expedição contínua de todos os segmentos de nov/2026).
- Patches em lote: `tools\tds\aplicar_lote.sh`. UPDDISTR automático (job + `upddistr_param.json`): `tools\virada\upd_lote.sh` / `upd_job.sh`.
- Backups em `C:\TOTVS\backup`; pastas antigas `*_2410`.
