# Protheus local – estudos

Material de estudo do ambiente **local de testes** do Protheus (release 12.1.2510, banco MSSQL, Grupo 99 – TESTE). Este ambiente não tem relação com a produção da empresa.

## Conteúdo

| Pasta | O que tem |
|---|---|
| `estudos/` | Anotações e procedimentos: Ativo Fixo, importador MILE, plano e procedimento da virada para a 2510. |
| `tools/tds/` | Scripts do TDS-LS CLI (`advpls`): compilar fontes, aplicar patch, aplicar patches em lote. |
| `tools/virada/` | Scripts e log da virada de 28/11/2026: backup a frio, troca de binários e RPO, troca do DBAccess, UPDDISTR em lote por job. |
| `fontes/` | Fontes ADVPL/TLPP próprios de estudo. |
| `CLAUDE.md` | Descrição do ambiente (portas, caminhos, regras) usada pelo Claude Code. |

## O que fica de fora

O `.gitignore` ignora tudo por padrão. ERP, RPO, `Protheus_Data`, DBAccess, License Server, pacotes de atualização e backups nunca entram no repositório.

**Senhas:** o `tools/tds/auth.ini` guarda a senha do admin e **não é versionado**. Para usar os scripts do TDS numa máquina nova, crie o arquivo a partir do modelo `tools/tds/auth.ini.exemplo` e preencha `psw=`.
