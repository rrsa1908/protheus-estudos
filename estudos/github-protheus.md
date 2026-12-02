# Protheus no GitHub – o que estudar

Levantamento feito em 01/12/2026 pela busca pública do GitHub. Termos `advpl`, `tlpp` e `protheus`: cerca de 1.300, 260 e 1.440 repositórios. As estrelas (★) e o último mês de atualização são dessa data.

Organizado por prioridade para o **Protheus local** (release 12.1.2510, estudos de Ativo Fixo e Contabilidade, scripts da virada).

## 1. Prioridade agora (ligado ao que já fazemos)

| Repositório | Por que estudar |
|---|---|
| [jeanvga/relatorios-protheus-legado](https://github.com/jeanvga/relatorios-protheus-legado) ★22 · 2026-07 | Fontes dos **relatórios descontinuados na 12.1.2510**, adaptados para compilar como `User Function` no RPO do cliente. Basta compilar e trocar no menu (SIGACFG → Menus) o tipo de "Função Protheus" para "Função de Usuário". Inclui `CTBR010R4` (renomeado `CTBR00R4`). Fontes em CP1252: não converter para UTF-8. **Antes de compilar no RPO, revisar o código e confirmar com o Robson.** |
| [totvs/engpro-advpl-tlpp-skills](https://github.com/totvs/engpro-advpl-tlpp-skills) ★181 · 2026-10 | **Oficial da Engenharia Protheus.** Skills no padrão Agent Skills (`SKILL.md`) para agentes de IA, inclusive o Claude Code, escreverem ADVPL/TLPP com qualidade. Traz modelos de `CLAUDE.md`/`AGENTS.md`. Licença MIT. Candidato natural a instalar nas sessões do Protheus, depois de ler as skills. |
| [tgmti/ProtheusAutoUPD](https://github.com/tgmti/ProtheusAutoUPD) ★14 · 2021-04 | PowerShell para compilar fontes, aplicar patches e rodar **UPDDISTR via job**: o mesmo problema dos nossos `tools/tds/aplicar_lote.sh` e `tools/virada/upd_lote.sh`. Vale comparar: desfragmenta o RPO depois de compilar e separa logs de erro e sucesso. |
| [totvs/tds-vscode](https://github.com/totvs/tds-vscode) ★223 · 2026-11 | A extensão que usamos. Ler as *issues* sobre a 2510, porta multiprotocolo e `secure=1`. Ajuda a investigar por que o `compilar.ps1 -SoAutenticar` sai sem log. Acompanhar com **Watch → Releases**. |
| [killerall/advtec-logprofiler-reader](https://github.com/killerall/advtec-logprofiler-reader) ★12 · 2022-12 | Lê o LogProfiler do AppServer. Útil para achar rotina lenta no ambiente local. |

## 2. Base de ADVPL / TLPP (aprender a linguagem)

| Repositório | Conteúdo |
|---|---|
| [julianeventeu/advpl-first-steps](https://github.com/julianeventeu/advpl-first-steps) ★19 | Sintaxe ADVPL para iniciantes. |
| [julianeventeu/Dominando-MVC-AdvPL](https://github.com/julianeventeu/Dominando-MVC-AdvPL) ★43 | Fontes de apoio do material de MVC. Base para entender cadastros como o ATFA012 (Ativo Fixo). |
| [dan-atilio/AdvPL](https://github.com/dan-atilio/AdvPL) ★245 · 2026-05 | O mais estrelado: fontes do blog Terminal de Informação. |
| [siga0984/Blog](https://github.com/siga0984/Blog) ★40 | Fontes do blog "Tudo em AdvPL", com foco em AppServer e desempenho. |
| [NaldoDj-zz/BlackTDN](https://github.com/NaldoDj-zz/BlackTDN) ★62 | Exemplos de programas, classes e funções (antigo, mas didático). |
| [totvs/tlpp-samples](https://github.com/totvs/tlpp-samples) e [totvs/tlpp-core-resources](https://github.com/totvs/tlpp-core-resources) | Exemplos oficiais da linguagem TLPP. |

## 3. REST e integrações

| Repositório | Conteúdo |
|---|---|
| [totvs/tlpp-sample-rest](https://github.com/totvs/tlpp-sample-rest) ★51 | Exemplos oficiais de REST com tlppCore. Nosso REST está na porta 8080 (`/rest`). |
| [totvs/tlpp-sample-rest-documentation](https://github.com/totvs/tlpp-sample-rest-documentation) ★34 | Documentação automática de APIs REST. |
| [totvs/tlpp-oAuth2](https://github.com/totvs/tlpp-oAuth2) | Autenticação OAuth2 no REST. |
| [saulogm/advpl-excel](https://github.com/saulogm/advpl-excel) ★67 | Classe para ler e gravar `.xlsx`. Útil para importar planilhas de bens do Ativo Fixo. |

## 4. Testes e qualidade

| Repositório | Conteúdo |
|---|---|
| [totvs/tlpp-probat-samples](https://github.com/totvs/tlpp-probat-samples) ★27 | PROBAT, o motor oficial de testes unitários do tlppCore. |
| [totvs/tir](https://github.com/totvs/tir) ★124 · 2026-12 e [totvs/tir-script-samples](https://github.com/totvs/tir-script-samples) | TIR: robô em Python que testa telas do SmartClient HTML (nosso 8099). |
| [totvs/protheus-ci-universo](https://github.com/totvs/protheus-ci-universo) ★40 e [totvs/pipeline-ci-protheus](https://github.com/totvs/pipeline-ci-protheus) | Integração contínua para customizações Protheus (Universo TOTVS 2025). |

## 5. Ambiente e infraestrutura

| Repositório | Conteúdo |
|---|---|
| [emebatista/docker-protheus-2510](https://github.com/emebatista/docker-protheus-2510) ★12 · 2025-10 | Protheus 2510 em Docker. Alternativa para um segundo ambiente de testes. |
| [juliansantosinfo/TOTVS-Protheus-in-Docker](https://github.com/juliansantosinfo/TOTVS-Protheus-in-Docker) ★32 · 2026-10 | Protheus em containers para desenvolvimento. |
| [imsys/Protheus-Include](https://github.com/imsys/Protheus-Include) ★40 | Cópia dos includes (`.ch`). Os oficiais estão em `C:\TOTVS\Erp\Protheus\include`. |

## Cuidados

- **Licença e origem:** repositórios da comunidade não são oficiais. Revisar o código antes de compilar no RPO, que só acontece com confirmação do Robson.
- **Plugins de IA de terceiros**, como o `thalysjuvenal/advpl-specialist` (★204, plugin para Claude Code): ler o conteúdo antes de instalar. Plugin executa instruções e, às vezes, comandos. O oficial da TOTVS (`engpro-advpl-tlpp-skills`) é a primeira opção.
- **Encoding:** fontes ADVPL costumam estar em CP1252. O `.gitattributes` deste repositório já evita a conversão.

## Próximos passos sugeridos

1. Ler as skills de `totvs/engpro-advpl-tlpp-skills` e decidir quais instalar nas sessões do Protheus.
2. Ver se algum relatório usado nos estudos (Ativo Fixo, Contabilidade) está entre os descontinuados da 2510, e testar a versão do `relatorios-protheus-legado` no ambiente local.
3. Comparar o `ProtheusAutoUPD` com os nossos scripts de patch e UPDDISTR.
