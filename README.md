# Protheus local – estudos

Material de estudo do ambiente **local de testes** do Protheus (release 12.1.2510, banco MSSQL, Grupo 99 – TESTE). Este ambiente não tem relação com a produção da empresa.

## Comece por aqui: o método por tema e etapa

**[metodo/MAPA.md](metodo/MAPA.md)** reúne todo o conteúdo em 11 temas e 53 etapas, cada uma com o que ler, executar e entregar. A versão interativa é o `metodo/portal.html`: busca, navegação por etapa e comandos e prompts com as variáveis do projeto, prontos para copiar. Os dois são gerados a partir de `metodo/catalogo.json` por `metodo/gerar_portal.ps1`.

## Conteúdo

| Pasta | O que tem |
|---|---|
| `metodo/` | Catálogo do método (fonte única), portal interativo e mapa gerados. |
| `estudos/` | Estudos de implantação, O2C, importação de dados, obrigações fiscais, Configurador de Tributos e fórmulas, TAF, EIC, Ativo Fixo, ambientes cloud, virada 2510 e fontes externas. |
| `tools/diagnostico/` | Diagnósticos só leitura: O2C (Q01–Q14) e auditoria do Configurador de Tributos (C01–C08). |
| `tools/migracao/` | Gerador de layouts a partir do dicionário, validação pós-carga (V01–V15) e simulação de prontidão das obrigações (S01–S10). |
| `tools/cloud/` | Conexão com ambientes cloud (perfis sem senha; credenciais criptografadas pelo Windows). |
| `.claude/skills/` | Skills do Claude Code: método, desenvolvimento, O2C, dados, cloud e 11 skills oficiais TOTVS. |
| `tools/tds/` | Scripts do TDS-LS CLI (`advpls`): compilar fontes, aplicar patch, aplicar patches em lote. |
| `tools/virada/` | Scripts e log da virada de 28/11/2026: backup a frio, troca de binários e RPO, troca do DBAccess, UPDDISTR em lote por job. |
| `fontes/` | Fontes ADVPL/TLPP próprios de estudo. |
| `CLAUDE.md` | Descrição do ambiente (portas, caminhos, regras) usada pelo Claude Code. |

## O que fica de fora

O `.gitignore` ignora tudo por padrão. ERP, RPO, `Protheus_Data`, DBAccess, License Server, pacotes de atualização e backups nunca entram no repositório.

**Senhas:** o `tools/tds/auth.ini` guarda a senha do admin e **não é versionado**. Para usar os scripts do TDS numa máquina nova, crie o arquivo a partir do modelo `tools/tds/auth.ini.exemplo` e preencha `psw=`.
