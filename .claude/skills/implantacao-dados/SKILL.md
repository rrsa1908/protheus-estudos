---
name: implantacao-dados
description: Plano e execução de importação de dados (carga inicial de implantação ou saneamento de revitalização) no Protheus, e prontidão para as obrigações fiscais. Use quando o Robson falar em migração, carga, importação de cadastros/saldos/títulos/ativo/contratos, layout de importação, MILE, planilha de carga, saneamento de cadastro, duplicidade, revitalização, ensaio de carga, virada, conciliação de saldos, ou em preparar/simular a entrega de obrigações (NFS-e, SPED, EFD-Contribuições, Reinf, ECD, ECF, DCTFWeb, reforma CBS/IBS) numa implantação.
---

# Importação de dados e prontidão fiscal

Bases de conhecimento (ler a seção pertinente antes de responder):
- `C:\TOTVS\estudos\plano-importacao-dados.md`: princípios, implantação × revitalização, ondas, campos de integração, padrão de arquivo, ensaios, conciliação, RACI;
- `C:\TOTVS\estudos\obrigacoes-fiscais-implantacao.md`: mapa das obrigações, simulação em 3 níveis, testes F01–F10, checklist de virada.

Ferramentas (`C:\TOTVS\tools\migracao\`, todas só leitura no banco):
| Ferramenta | Comando |
|---|---|
| Fichas e modelos de layout | `.\gerar_layout.ps1 -Tabelas SA1,SA2,SB1,... -Saida <pasta> [-Sufixo 990] [-Servidor] [-Banco]` |
| Qualidade e integridade | `sqlcmd ... -f 65001 -i validar_carga.sql -v SUF=<sufixo> FIL=<filial>` |
| Prontidão das obrigações | `sqlcmd ... -f 65001 -i simular_obrigacoes.sql -v SUF=<sufixo>` |

Ambiente local: `-S localhost -E -d TOTVS`, `SUF=990`, `FIL=01`.

## Como agir
1. Identificar se é **implantação** (carga a partir do legado) ou **revitalização** (diagnóstico + saneamento de uma base Protheus).
2. Montar as **ondas** pela ordem de dependência (Seção 3 do plano). Nunca propor `INSERT` direto: carga pelo MILE (MVC de preferência) ou pela rotina padrão.
3. Gerar as fichas com `gerar_layout.ps1` **a partir do dicionário da base em questão**. Usar o modelo **essencial**, que já traz obrigatórios + campos de integração.
4. Arquivos: `;`, ANSI sem BOM, CR+LF, ≤ 1.022 caracteres por linha, cabeçalho na linha 1, datas `AAAAMMDD`.
5. Depois de cada carga: `validar_carga.sql` + `simular_obrigacoes.sql` + conciliação com a origem.
6. Obrigações: simulação seca (S01–S10) desde o primeiro ensaio; geração e validação no PVA no E2; transmissão em ambiente de testes antes da virada; "entrega sombra" nos meses 1 e 2.

## Cuidados
- **Dados reais (cadastros, valores, resultado das consultas) nunca vão para o git nem para os estudos.** Arquivos de carga e relatórios ficam no ambiente do cliente. Em base de cliente, só com autorização expressa do Robson; nunca as conexões do `dashboard_totvs`.
- Tabela que ainda não existe fisicamente (o Protheus cria no primeiro uso) faz só o bloco dela falhar nas consultas: informar isso, não é erro de base.
- Prazos de obrigações: indicar sempre a conferência no calendário oficial vigente.
- Campo novo descoberto como importante para uma integração vai para o `$Integracao` do `gerar_layout.ps1` e, se fizer sentido, vira verificação no `simular_obrigacoes.sql`, testada no ambiente local.
